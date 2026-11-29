# Plot the ishihara plate

Each dot is coloured by sampling lightness at random, so the numeral can
only be distinguished from the background by hue, not brightness.

## Usage

``` r
gg_ishihara(
  overlayed_circle,
  n_points = 50,
  text_hue = 30,
  background_hue = 130,
  lightness = c(45, 75)
)
```

## Arguments

- overlayed_circle:

  data frame of packed circles, as created by
  [`ishihara_data()`](https://njtierney.github.io/ishihara/reference/ishihara_data.md),
  with `x`, `y`, `radius`, and `in_text` columns

- n_points:

  number of vertices used to draw each circle

- text_hue, background_hue:

  hues of the text and background dots, in degrees on the colour wheel

- lightness:

  range of lightness values to sample from; deliberately the same for
  text and background dots so brightness carries no signal
