# ishihara 0.0.1.9000

* `gg_ishihara()` now colours each dot individually, sampling lightness at random (new `text_hue`, `background_hue`, and `lightness` arguments) so the numeral is only visible through hue.

* `glyph()` now uses systemfonts instead of fontr to extract glyph outlines, dropping the GitHub-only dependency. The `nseg` argument is replaced by `tolerance`, and the output gains a `contour` column identifying each closed path of the glyph.

* `ishihara_data()` now returns one row per circle with a `radius` column, deferring vertex generation to `gg_ishihara()`.

* The sf dependency has been dropped: `ishihara_data()` now computes circle/glyph intersections directly and returns a data frame instead of an sf object.

* Only `ishihara_data()` and `gg_ishihara()` are now exported; all other functions are internal.

* Added first pass of functions from proof-of-concept
* Added a `NEWS.md` file to track changes to the package.
