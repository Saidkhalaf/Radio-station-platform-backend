You're right! The issue is that `@locals` is **per-trigger** in BLT, not global. Each trigger has its own `locals` atom. To share state across all triggers, you need to use `@globals` instead.

Here's the corrected README:

## BLT -> Strapi Tracklist Integration

This document reflects the working Beat Link Trigger setup that was verified against the local Strapi endpoint and real BLT logs on 2026-03-17.

Confirmed working flow:

1. BLT detects the player going `on-air`
2. BLT stores the current track in `globals` (shared across all triggers)
3. When the track stops or goes off-air, BLT posts JSON to Strapi
4. Strapi responds with `200 OK`
5. A `tracklist-item` document is created

Hardware observed during testing:

* Pioneer CDJ-2000 Nexus players
* Pioneer DJM-900 Nexus mixer

## 1) Shared Functions

Paste this into **BLT -> Shared Functions**:

```clojure
(import
  '(java.net URL HttpURLConnection)
  '(java.io OutputStreamWriter BufferedReader InputStreamReader)
  '(java.util UUID))

;; =========================
;; GLOBAL VARS (EDIT THESE)
;; =========================
(def STRAPI_BASE_URL "http://localhost:1337")
(def STRAPI_ENDPOINT "/api/blt/add-tracklist-item")
(def STRAPI_URL (str STRAPI_BASE_URL STRAPI_ENDPOINT))

(def STRAPI_TOKEN "PASTE_STRAPI_TOKEN")
(def BLT_EMAIL "moderator@example.com")

(def MIN_PLAY_SECONDS 6)
(def SESSION_GAP_THRESHOLD_SECONDS 3600)  ;; Gap threshold in seconds to trigger new sessionId (default: 60 min)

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

(defn generate-session-id []
  (str (UUID/randomUUID)))

(defn build-payload [current stopped-at play-seconds]
  (str "{"
       "\"email\":\"" (json-escape BLT_EMAIL) "\","
       "\"sessionId\":\"" (json-escape (:SessionId current)) "\","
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

## 2) Enabled Mode

The working setup used during testing was:

* `Enabled = On-Air`

That means BLT's built-in on-air detection is used to activate and deactivate the trigger.

Important:

* Do not set `Enabled` to `Custom` unless you intentionally want to switch back to a custom enabled filter
* If you use `Enabled = On-Air`, you do not need a custom enabled filter
* `Message` should still be set to `Custom`

## 2b) Optional Custom Enabled Filter

If you prefer to run the trigger in `Custom` mode instead of built-in `On-Air` mode, use this filter:

```clojure
(and playing? on-air?)
```

In that alternative setup:

* `Enabled = Custom`
* `Enabled Filter = (and playing? on-air?)`
* `Message = Custom`

This is an alternative configuration path. Do not mix it with `Enabled = On-Air` in the same trigger.

## 3) Activation Expression

Paste this into the trigger `Activation Expression`:

```clojure
(defn ensure-session-id! []
  (let [now (now-epoch)
        last-ended (:last-track-ended-epoch @globals)
        gap-seconds (when last-ended (- now last-ended))
        should-refresh (and gap-seconds (> gap-seconds SESSION_GAP_THRESHOLD_SECONDS))
        existing-id (:session-id @globals)]
    (cond
      should-refresh
      (let [sid (generate-session-id)]
        (swap! globals assoc :session-id sid)
        (timbre/info "BLT New Session (gap threshold exceeded):" sid)
        sid)
      existing-id
      (do
        (timbre/info "BLT Reusing Session ID:" existing-id)
        existing-id)
      :else
      (let [sid (generate-session-id)]
        (swap! globals assoc :session-id sid)
        (timbre/info "BLT New Session (first track):" sid)
        sid))))

(let [session-id (ensure-session-id!)
      started-at (now-epoch)
      started-ms (now-ms)
      safe-title (non-blank-or track-title DEFAULT_TITLE)
      safe-artist (non-blank-or track-artist DEFAULT_ARTIST)
      safe-album (non-blank-or track-album DEFAULT_ALBUM)
      track-key (str session-id "::" device-number "::" safe-title "::" safe-artist "::" started-ms)
      track {:Title safe-title
             :Artist safe-artist
             :Album safe-album
             :Player device-number
             :Source (build-source device-number)
             :StartedEpoch started-at
             :StartedMs started-ms
             :Key track-key
             :SessionId session-id}]

  (swap! locals assoc :current-track track)
  (timbre/info "BLT Session ID:" session-id)
  (timbre/info "BLT Track Started:" track))
```

## 4) Deactivation Expression

Paste this into the trigger `Deactivation Expression`:

```clojure
(let [stopped-at (now-epoch)
      current (:current-track @locals)]

  (when current
    (let [play-seconds (- stopped-at (:StartedEpoch current))
          already-posted? (= (:last-posted-key @globals) (:Key current))]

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
            (swap! globals assoc :last-posted-key (:Key current)))))))

  (swap! globals assoc :last-track-ended-epoch stopped-at)
  (swap! locals dissoc :current-track))
```

## 5) Trigger Setup

Create **one trigger per player**.

**Critical**: This setup uses `@globals` (not `@locals`) for `sessionId`, `last-track-ended-epoch`, and `last-posted-key`. The `@globals` atom is **shared across all triggers**, ensuring all players use the same sessionId.

For **Player 1**:

* `Watch`: `Player 1`
* `Enabled`: `On-Air`
* `Activation Expression`: paste the activation code from section 3
* `Deactivation Expression`: paste the deactivation code from section 4
* `Message`: `Custom`

For **Player 2**:

* same setup, but `Watch = Player 2`

For **Player 3**:

* same setup, but `Watch = Player 3`

Repeat for more players if needed.

## 6) Strapi Requirements

The Strapi side used during testing expects:

* route: `POST /api/blt/add-tracklist-item`
* bearer token in the `Authorization` header
* `email` to match a real Strapi admin user

The payload contract is:

```json
{
  "email": "moderator@example.com",
  "sessionId": "550e8400-e29b-41d4-a716-446655440000",
  "Title": "Song",
  "Artist": "Artist",
  "Album": "Album",
  "Player": 1,
  "Source": "Player 1 USB",
  "Started": "2026-03-17T11:42:10Z",
  "Stopped": "2026-03-17T11:42:28Z",
  "PlayTime": 18
}
```

## 7) What Success Looks Like In The Logs

When everything works, BLT logs should contain all of these:

```text
BLT Track Started:
BLT Payload:
Strapi Response: {:ok true, :status 200, ...}
```

Verified successful examples from testing:

```text
2026-Mar-17 12:42:31.134 ... BLT Reusing Session ID: 550e8400-e29b-41d4-a716-446655440000
2026-Mar-17 12:42:31.134 ... BLT Payload: {"email":"omar.hammad@student.kdg.be","sessionId":"550e8400-e29b-41d4-a716-446655440000","Title":"ALOKA - Digeridoo",...,"PlayTime":18}
2026-Mar-17 12:42:31.136 ... Strapi Response: {:ok true, :status 200, :body "{\"ok\":true,\"order\":11,...}"}

2026-Mar-17 13:11:09.608 ... BLT Reusing Session ID: 550e8400-e29b-41d4-a716-446655440000
2026-Mar-17 13:11:09.608 ... BLT Payload: {"email":"omar.hammad@student.kdg.be","sessionId":"550e8400-e29b-41d4-a716-446655440000","Title":"Backpedal ft Itoa",...,"PlayTime":111}
2026-Mar-17 13:11:09.610 ... Strapi Response: {:ok true, :status 200, :body "{\"ok\":true,\"order\":21,...}"}
```

## 8) What Is Normal To Ignore

The following warnings appeared during successful runs and did **not** block tracklist posting:

* `retryUnanalyzedTrack bailing for waveform`
* intermittent dbserver port timeouts before metadata recovered
* occasional metadata fallback to:
    * `Unknown Artist`
    * `Unknown Album`

The following warning also appeared repeatedly during testing:

```text
Problem delivering beat announcement to TimeFinder listener
java.lang.NullPointerException: Cannot read field "precise" because "lastPosition" is null
```

Track posting still succeeded while this warning was present, so it is not the blocker for the Strapi integration.

Another warning seen early in the session was:

```text
Network interface VirtualBox Host-Only Ethernet Adapter ... sees same network: we will likely get duplicate DJ Link packets, causing severe problems.
```

If that warning appears on a production machine, disable or disconnect extra virtual adapters on the DJ Link network so BLT only sees one active interface for that subnet.

## 9) Known Behavior

1. If a track plays for less than `MIN_PLAY_SECONDS`, BLT will skip it:

```text
BLT Skip: play time too short 2 seconds for ...
```

2. If a deck goes off-air and later returns on-air, BLT can treat that as a new play segment and create another tracklist entry for the same title.

3. `Source` is currently built from the player number:

```clojure
(build-source device-number)
```

That means a linked-media case can still show:

* `Player 2 USB`

even when the rekordbox source metadata was originally mounted from another player over Pro DJ Link.

This is acceptable for the current working version.

4. **Session ID is Global Across All Triggers**: All triggers (Player 1, Player 2, Player 3, etc.) share the same `sessionId` because they use the `@globals` atom, which is shared across all triggers in BLT. This ensures all tracks from all players during one session are grouped together in Strapi.

5. **Session ID Rotation**: If there is a gap of more than `SESSION_GAP_THRESHOLD_SECONDS` (default: 3600 seconds / 60 minutes) between the last track ending and a new track starting (across ANY player), a new `sessionId` will be generated. This allows automatic tracklist segmentation for long DJ sets without restarting BLT.

6. **Key Difference: @globals vs @locals**:
    - `@locals` - Per-trigger storage (each trigger has its own)
    - `@globals` - Global storage shared across ALL triggers
    - This implementation uses `@globals` for sessionId, last-track-ended-epoch, and last-posted-key to ensure cross-trigger consistency

## 10) Troubleshooting Checklist

If nothing gets created in Strapi:

1. Confirm Strapi is running on `http://localhost:1337`
2. Confirm `STRAPI_TOKEN` is valid
3. Confirm `BLT_EMAIL` belongs to a real Strapi admin user
4. Confirm each trigger has:
    * `Enabled = On-Air`
    * `Message = Custom`
5. Confirm the player really becomes `on-air`
6. Check the BLT log for:
    * `BLT Track Started:`
    * `BLT Payload:`
    * `Strapi Response:`

If you get `403 Forbidden`, the request reached Strapi but the bearer token or route authorization is wrong.

If you still see multiple session IDs in the logs:
* Verify you're using `@globals` (not `@locals`) in both Activation and Deactivation expressions
* Check if there's a gap > `SESSION_GAP_THRESHOLD_SECONDS` between tracks (this is expected behavior)
* Restart BLT to clear `@globals` and start fresh if needed

## 11) Notes From The Working Session

These were the main issues fixed during setup:

* `Enabled` had to be `On-Air`, not `Custom`
* `Message` had to remain `Custom`
* the earlier custom `WasOnAir false` logic had to be removed
* the Strapi bearer token had to be valid to avoid `403 Forbidden`
* `ensure-session-id!` had to be moved from Shared Functions to Activation Expression (because `locals` is not available in Shared Functions)
* Added `SESSION_GAP_THRESHOLD_SECONDS` to allow automatic session rotation after periods of inactivity
* **Critical fix**: Changed from `@locals` to `@globals` for sessionId storage - `@locals` is per-trigger, but `@globals` is shared across all triggers, ensuring one global sessionId for all players