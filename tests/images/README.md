# Test photos

`fetch.py` downloads the photos that `tests/gui/shots.sh` opens for the
screenshots in docs/, from Wikimedia Commons, as 1920 pixel wide
renditions. Both are CC0 (the license was read on each photo's Commons
page; `manifest.json` has author, license and page). They stay out of
git to keep the repository small; `fetch.py` makes the same set
anywhere.

    tests/images/fetch.py

| File | What | Author | License |
|---|---|---|---|
| alps-grenoble.jpg | [the Western Alps from Grenoble](https://commons.wikimedia.org/wiki/File:View_in_an_easterly_direction_towards_the_Western_Alps_at_the_location_of_Grenoble.jpg) | Dktue | CC0 |
| kulmbach-rooftops.jpg | [the old town rooftops of Kulmbach](https://commons.wikimedia.org/wiki/File:Old_Town_Rooftops_of_Kulmbach_-_20250725.jpg) | Izeberg007 | CC0 |

Without them the GUI test draws a picture of its own. No other photos
are used by the tests, and the user's own photos never.
