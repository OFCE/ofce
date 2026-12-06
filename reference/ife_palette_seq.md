# Palette IFE séquentielle, du faible au fort (bêta)

Pour une grandeur ordonnée (taux, carte de chaleur) : du clair au foncé.
`"petrole"` est la palette principale ; `"ambre"` sert pour une seconde
mesure placée à côté d'une carte en pétrole. Jusqu'à 5 couleurs en
pétrole (4 en ambre), ce sont exactement des couleurs du design system ;
au-delà, elles sont interpolées entre celles-ci.

## Usage

``` r
ife_palette_seq(n = 5, famille = c("petrole", "ambre"))
```

## Arguments

- n:

  nombre de couleurs (5 par défaut).

- famille:

  `"petrole"` (défaut) ou `"ambre"`.

## Value

un vecteur de `n` codes couleur (HEX), du plus clair au plus foncé.

## See also

Other palettes IFE:
[`ife_linetypes()`](https://ofce.github.io/ofce/reference/ife_linetypes.md),
[`ife_palette()`](https://ofce.github.io/ofce/reference/ife_palette.md),
[`ife_palette_autres()`](https://ofce.github.io/ofce/reference/ife_palette_autres.md),
[`ife_palette_div()`](https://ofce.github.io/ofce/reference/ife_palette_div.md),
[`ife_palette_focus()`](https://ofce.github.io/ofce/reference/ife_palette_focus.md),
[`ife_teintes()`](https://ofce.github.io/ofce/reference/ife_teintes.md)

## Examples

``` r
ife_palette_seq()
#> [1] "#96DCF8" "#44C0C7" "#1D7F8C" "#21606E" "#29242F"
ife_palette_seq(7)
#> [1] "#96DCF8" "#63C9D7" "#37A9B2" "#1D7F8C" "#206A77" "#294B58" "#29242F"
ife_palette_seq(4, famille = "ambre")
#> [1] "#FDD7A6" "#E39A14" "#A26800" "#663900"
```
