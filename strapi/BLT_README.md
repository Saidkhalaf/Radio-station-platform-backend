## 1) Shared Functions

Paste this into **BLT → Shared Functions**:

```clojure
(import
  '(java.net URL HttpURLConnection)
  '(java.io OutputStreamWriter BufferedReader InputStreamReader))

;; =========================
;; GLOBAL VARS (EDIT THESE)
;; =========================
(def STRAPI_BASE_URL "http://localhost:1337")
(def STRAPI_ENDPOINT "/api/blt/add-tracklist-item")
(def STRAPI_URL (str STRAPI_BASE_URL STRAPI_ENDPOINT))

(def STRAPI_TOKEN "PASTE_STRAPI_TOKEN")
(def BLT_EMAIL "moderator@example.com")

(def MIN_PLAY_SECONDS 6)
(def DEFAULT_TITLE "Unknown Title")
(def DEFAULT_ARTIST "Unknown Artist")
(def DEFAULT_ALBUM "Unknown Album")
(def DEFAULT_SOURCE_SUFFIX "USB")

;; =========================
;; HELPERS
;; =========================
(defn json-escape [s]
  (-> (str (or s ""))
      (.replace "\\" "\\\\")
      (.replace "\"" "\\\"")
      (.replace "\n" "\\n")
      (.replace "\r" "\\r")
      (.replace "\t" "\\t")))

(defn now-ms []
  (System/currentTimeMillis))

(defn now-epoch []
  (quot (now-ms) 1000))

(defn pad2 [n]
  (if (< n 10) (str "0" n) (str n)))

(defn epoch->iso-utc [epoch-sec]
  (let [ms (* epoch-sec 1000)
        cal (java.util.Calendar/getInstance
             (java.util.TimeZone/getTimeZone "UTC"))]
    (.setTimeInMillis cal ms)
    (str (.get cal java.util.Calendar/YEAR) "-"
         (pad2 (inc (.get cal java.util.Calendar/MONTH))) "-"
         (pad2 (.get cal java.util.Calendar/DAY_OF_MONTH)) "T"
         (pad2 (.get cal java.util.Calendar/HOUR_OF_DAY)) ":"
         (pad2 (.get cal java.util.Calendar/MINUTE)) ":"
         (pad2 (.get cal java.util.Calendar/SECOND)) "Z")))

(defn non-blank-or [value fallback]
  (let [s (str (or value ""))]
    (if (= "" (.trim s)) fallback s)))

(defn build-source [device-number]
  (str "Player " device-number " " DEFAULT_SOURCE_SUFFIX))

(defn read-stream [stream]
  (if (nil? stream)
    ""
    (with-open [reader (BufferedReader. (InputStreamReader. stream "UTF-8"))]
      (loop [acc ""]
        (let [line (.readLine reader)]
          (if (nil? line)
            acc
            (recur (str acc line "\n"))))))))

(defn success-status? [status]
  (and (number? status) (>= status 200) (< status 300)))

(defn build-payload [current stopped-at play-seconds]
  (str "{"
       "\"email\":\"" (json-escape BLT_EMAIL) "\","
       "\"Title\":\"" (json-escape (:Title current)) "\","
       "\"Artist\":\"" (json-escape (:Artist current)) "\","
       "\"Album\":\"" (json-escape (:Album current)) "\","
       "\"Player\":" (:Player current) ","
       "\"Source\":\"" (json-escape (:Source current)) "\","
       "\"Started\":\"" (epoch->iso-utc (:StartedEpoch current)) "\","
       "\"Stopped\":\"" (epoch->iso-utc stopped-at) "\","
       "\"PlayTime\":" play-seconds
       "}"))

(defn post-json! [payload]
  (try
    (let [conn ^HttpURLConnection (.openConnection (URL. STRAPI_URL))]
      (.setRequestMethod conn "POST")
      (.setDoOutput conn true)
      (.setConnectTimeout conn 10000)
      (.setReadTimeout conn 10000)

      (.setRequestProperty conn "Content-Type" "application/json")
      (.setRequestProperty conn "Authorization" (str "Bearer " STRAPI_TOKEN))

      (with-open [writer (OutputStreamWriter. (.getOutputStream conn) "UTF-8")]
        (.write writer payload)
        (.flush writer))

      (let [status (.getResponseCode conn)
            body (if (success-status? status)
                   (read-stream (.getInputStream conn))
                   (read-stream (.getErrorStream conn)))]
        {:ok (success-status? status)
         :status status
         :body body}))
    (catch Exception e
      {:ok false
       :status 0
       :body (.getMessage e)})))
```

## 2) Enabled Filter Expression

Use this for the trigger filter:

```clojure
(and playing? on-air?)
```

That’s a good fit for your goal, but remember what BLT does here: the trigger becomes inactive not only when playback stops, but also when it becomes disabled, and deactivation fires in both cases. So if a deck drops off-air while still technically playing, your stop logic will run at that moment. ([blt-guide.deepsymmetry.org][1])

## 3) Activation Expression

Use this when the track starts:

```clojure
(let [started-at (now-epoch)
      started-ms (now-ms)
      safe-title (non-blank-or track-title DEFAULT_TITLE)
      safe-artist (non-blank-or track-artist DEFAULT_ARTIST)
      safe-album (non-blank-or track-album DEFAULT_ALBUM)
      track-key (str device-number "::" safe-title "::" safe-artist "::" started-ms)
      track {:Title safe-title
             :Artist safe-artist
             :Album safe-album
             :Player device-number
             :Source (build-source device-number)
             :StartedEpoch started-at
             :StartedMs started-ms
             :Key track-key}]

  (swap! locals assoc :current-track track)
  (timbre/info "BLT Track Started:" track))
```

## 4) Deactivation Expression

Use this when the track stops:

```clojure
(let [stopped-at (now-epoch)
      current (:current-track @locals)]

  (when current
    (let [play-seconds (- stopped-at (:StartedEpoch current))
          already-posted? (= (:last-posted-key @locals) (:Key current))]

      (cond
        already-posted?
        (timbre/info "BLT Skip: already posted" (:Key current))

        (< play-seconds MIN_PLAY_SECONDS)
        (timbre/info "BLT Skip: play time too short" play-seconds "seconds for" (:Key current))

        :else
        (let [payload (build-payload current stopped-at play-seconds)
              result (post-json! payload)]
          (timbre/info "BLT Payload:" payload)
          (timbre/info "Strapi Response:" result)

          (when (:ok result)
            (swap! locals assoc :last-posted-key (:Key current)))))))

  (swap! locals dissoc :current-track))
```

## 5) Trigger setup

Create **one trigger per player**.

For **Player 1**:

* Watch: `Player 1`
* Enabled: `Custom`
* Enabled Filter: paste the filter above
* Activation Expression: paste the activation code
* Deactivation Expression: paste the deactivation code
* Message: `Custom` so BLT does not send unwanted default MIDI messages when the trigger activates/deactivates. BLT’s Activation/Deactivation expressions are exactly where custom side effects like HTTP integration belong. ([blt-guide.deepsymmetry.org][1])

For **Player 2**:

* same setup, but Watch = `Player 2`

Repeat for more players if needed.

## 6) Steps to make sure it actually runs

```text
1. In Strapi, confirm your custom route is POST /api/blt/add-tracklist-item.
2. In BLT shared functions, set:
   - STRAPI_BASE_URL
   - STRAPI_TOKEN
   - BLT_EMAIL
3. Make sure BLT_EMAIL matches a real Strapi admin user email, because your controller does:
   where: { email }
4. In each trigger, set Enabled = Custom.
5. Paste the Enabled Filter, Activation, and Deactivation expressions.
6. Set Message = Custom.
7. Save the trigger, then open BLT logs and watch for:
   - "BLT Track Started:"
   - "BLT Payload:"
   - "Strapi Response:"
8. Test with a track that plays longer than MIN_PLAY_SECONDS.
9. Verify Strapi returns a 2xx response before expecting dedupe to kick in.
10. If nothing posts, check:
    - email is valid
    - token is valid
    - BLT can reach localhost:1337
    - Player is both playing and on-air
```

BLT’s own docs recommend using Timbre logging for debugging and checking the logs folder when expressions misbehave, which is exactly what you want while testing this. ([blt-guide.deepsymmetry.org][2])

## 8) Expected payload

This version sends:

```json
{
  "email": "moderator@example.com",
  "Title": "Song",
  "Artist": "Artist",
  "Album": "Album",
  "Player": 1,
  "Source": "Player 1 USB",
  "Started": "2026-03-13T12:00:00Z",
  "Stopped": "2026-03-13T12:01:05Z",
  "PlayTime": 65
}
```

That matches your controller contract.

Sources used:

* Beat Link Trigger — Trigger Expressions (`locals`, Enabled Filter, Activation, Deactivation): ([blt-guide.deepsymmetry.org][1])
* Beat Link Trigger — Triggers overview: ([blt-guide.deepsymmetry.org][3])
* Beat Link Trigger — Debugging and Timbre logging: ([blt-guide.deepsymmetry.org][2])

[1]: https://blt-guide.deepsymmetry.org/beat-link-trigger/8.0.0/Expressions_Trigger.html "Trigger Expressions :: Beat Link Trigger User Guide"
[2]: https://blt-guide.deepsymmetry.org/beat-link-trigger/8.0.0/Debugging.html "Debugging and Sharing :: Beat Link Trigger User Guide"
[3]: https://blt-guide.deepsymmetry.org/beat-link-trigger/8.0.0/Triggers.html "Triggers :: Beat Link Trigger User Guide"
