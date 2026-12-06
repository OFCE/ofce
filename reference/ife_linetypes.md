# Types de trait et formes de points IFE (facultatif)

Pour qu'un graphique en courbes reste lisible en noir et blanc : un type
de trait et une forme de point par série, dans l'ordre de
[`ife_palette()`](https://ofce.github.io/ofce/reference/ife_palette.md)
avec `usage = "courbes"`. Les formes 21 à 25 se remplissent avec `fill`
(couleur de la série) et `colour = "white"`.

## Usage

``` r
ife_linetypes(n = 6)

ife_shapes(n = 6)
```

## Arguments

- n:

  nombre de séries (6 au plus).

## Value

`ife_linetypes()` : des noms de types de trait ; `ife_shapes()` : des
codes de forme ggplot2.

## See also

Other palettes IFE:
[`ife_palette()`](https://ofce.github.io/ofce/reference/ife_palette.md),
[`ife_palette_autres()`](https://ofce.github.io/ofce/reference/ife_palette_autres.md),
[`ife_palette_div()`](https://ofce.github.io/ofce/reference/ife_palette_div.md),
[`ife_palette_focus()`](https://ofce.github.io/ofce/reference/ife_palette_focus.md),
[`ife_palette_seq()`](https://ofce.github.io/ofce/reference/ife_palette_seq.md),
[`ife_teintes()`](https://ofce.github.io/ofce/reference/ife_teintes.md)

## Examples

``` r
ife_linetypes(3)
#> [1] "solid"  "dashed" "dotted"
ife_shapes(3)
#> [1] 21 22 24
```
