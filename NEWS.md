# ishihara 0.0.1.9000

* `glyph()` now uses systemfonts instead of fontr to extract glyph outlines, dropping the GitHub-only dependency. The `nseg` argument is replaced by `tolerance`, and the output gains a `contour` column identifying each closed path of the glyph.

* Added first pass of functions from proof-of-concept
* Added a `NEWS.md` file to track changes to the package.
