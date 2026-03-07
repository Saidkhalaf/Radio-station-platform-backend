**Goal:**
Create a Strapi endpoint that accepts a CSV upload, creates **1 Track**, creates multiple **TracklistItem** entries from the CSV rows linked to that Track, and returns the new **trackId**.

---

**Steps:**

1. **Create endpoint**

    * `POST /api/tracks/import-csv`
    * Accept `multipart/form-data` with:

        * `file` → CSV file
        * `trackTitle` → optional string for Track title
    * Require **API Token authentication**.

2. **Processing logic**

    * Parse CSV with headers:
      `Title, Artist, Album, Player, Source, Started, Stopped, Play Time`
    * Create **Track** entry using `trackTitle`.
    * For each CSV row:

        * Convert `Play Time` → seconds
        * Convert `Started` and `Stopped` → ISO datetime
        * Create **TracklistItem** with:

            * `Order` (incrementing)
            * `Title, Artist, Album`
            * `Player`
            * `Source`
            * `Started`
            * `Stopped`
            * `PlayTime`
            * `track_id` = created Track id.

3. **Return result**

    * JSON response with created Track ID and number of items.

---

**Example request**

```bash
curl -X POST "http://localhost:1337/api/tracks/import-csv" \
  -H "Authorization: Bearer YOUR_API_TOKEN" \
  -F "trackTitle=DJ Set Feb 12" \
  -F "file=@djtest.csv"
```

---

**Example response**

```json
{
  "trackId": 42,
  "itemsCreated": 37
}
```
