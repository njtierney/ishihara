# Create Ishihara data

Create Ishihara data

## Usage

``` r
ishihara_data(text, text_prop = 0.8, n = 1000)
```

## Arguments

- text:

  string of one or more characters to hide in the plate

- text_prop:

  proportion of the plate filled by the text; the text is scaled so its
  bounding box fits the plate in both dimensions

- n:

  number of circles in the plate

## Value

data frame of packed circles (columns `id`, `x`, `y`, `radius`) with an
`in_text` column marking whether the text overlays each circle

## Examples

``` r
ishihara_data("s")
#> # A tibble: 1,000 × 5
#>          x        y radius    id in_text
#>      <dbl>    <dbl>  <dbl> <int> <lgl>  
#>  1 -0.631   0        0.631     1 TRUE   
#>  2  0.399   0        0.399     2 TRUE   
#>  3  0.0898 -0.736    0.399     3 TRUE   
#>  4  0.0898  0.736    0.399     4 TRUE   
#>  5  0.881   0.635    0.399     5 TRUE   
#>  6  1.40   -0.256    0.631     6 TRUE   
#>  7  0.873  -1.40     0.631     7 TRUE   
#>  8 -0.802  -1.25     0.631     8 TRUE   
#>  9 -1.37   -0.535    0.282     9 TRUE   
#> 10 -1.54    0.00167  0.282    10 TRUE   
#> # ℹ 990 more rows
```
