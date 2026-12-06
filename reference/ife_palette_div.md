# Palette IFE divergente, autour de zéro (bêta)

Rouge pour le négatif, pétrole pour le positif, gris au centre. Avec un
`n` impair, la couleur centrale est le gris neutre. Jusqu'à 7 couleurs,
ce sont exactement des couleurs du design system ; au-delà, elles sont
interpolées entre celles-ci. Écrire toujours le signe des valeurs.

## Usage

``` r
ife_palette_div(n = 7)
```

## Arguments

- n:

  nombre de couleurs (7 par défaut ; de préférence impair).

## Value

un vecteur de `n` codes couleur (HEX), du négatif au positif.

## See also

Other palettes IFE:
[`ife_linetypes()`](https://ofce.github.io/ofce/reference/ife_linetypes.md),
[`ife_palette()`](https://ofce.github.io/ofce/reference/ife_palette.md),
[`ife_palette_autres()`](https://ofce.github.io/ofce/reference/ife_palette_autres.md),
[`ife_palette_focus()`](https://ofce.github.io/ofce/reference/ife_palette_focus.md),
[`ife_palette_seq()`](https://ofce.github.io/ofce/reference/ife_palette_seq.md),
[`ife_teintes()`](https://ofce.github.io/ofce/reference/ife_teintes.md)

## Examples

``` r
ife_palette_div()
#> [1] "#7D0000" "#B42400" "#FFBBA9" "#E3E2E4" "#96DCF8" "#1D7F8C" "#21606E"
ife_palette_div(5)
#> [1] "#7D0000" "#B42400" "#E3E2E4" "#1D7F8C" "#21606E"
```
