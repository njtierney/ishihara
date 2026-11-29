# Proof of Concept

``` r

library(dplyr)
#> 
#> Attaching package: 'dplyr'
#> The following objects are masked from 'package:stats':
#> 
#>     filter, lag
#> The following objects are masked from 'package:base':
#> 
#>     intersect, setdiff, setequal, union
library(packcircles)
library(ggplot2)
library(ishihara)
```

Here’s the goal:

1.  Create a bunch of circles with `packcircles`.
2.  Pull in a vector font.
3.  Flag the circles that intersect the font outline
4.  Plot the circles that are intersected by the text
5.  Change the colour palette in ggplot2 to see the impact of
    colourblindness

The individual steps use internal functions;
[`ishihara_data()`](https://njtierney.github.io/ishihara/reference/ishihara_data.md)
wraps them all.

## 1. Create a bunch of circles

``` r

circle_plate <- ishihara:::create_circle_plate()
```

## 2. Pull in a vector font (and resize the font)

``` r

letter_s <- ishihara:::glyph("s") |> ishihara:::font_rescale(circle_plate)
```

## 3. Flag the circles that intersect the font outline

``` r

overlayed_circle <- ishihara:::overlay_text_in_circle(circle_plate, letter_s)
```

## 4. plot the object

``` r

gg_ishihara <- ggplot(overlayed_circle) +
  geom_polygon(
    aes(x, y, group = id, fill = in_text),
    colour = "white"
  ) +
  coord_fixed() +
  theme_void() +
  theme(legend.position = "none")
```

## 5. Change the colour palette in ggplot2 to see the impact of colourblindness

``` r

gg_ishihara + scale_fill_viridis_d()
```

![](proof-of-concept_files/figure-html/plot-multiple-colours-1.png)
