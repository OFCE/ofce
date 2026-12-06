# Palette IFE pour séries catégorielles (bêta)

Couleurs du design system IFE, à prendre **dans l'ordre**. Deux jeux
selon l'usage : `"barres"` (barres, aires : cinq couleurs au plus) et
`"courbes"` (courbes et points : six couleurs, plus foncées, lisibles en
trait fin). Au-delà, regrouper les séries en « Autres »
([`ife_palette_autres()`](https://ofce.github.io/ofce/reference/ife_palette_autres.md)),
mettre une série en avant
([`ife_palette_focus()`](https://ofce.github.io/ofce/reference/ife_palette_focus.md))
ou passer en facettes.

## Usage

``` r
ife_palette(n = 2, usage = c("barres", "courbes"), autres = FALSE)
```

## Arguments

- n:

  nombre de couleurs (2 par défaut).

- usage:

  `"barres"` (défaut) ou `"courbes"`.

- autres:

  si `TRUE`, ajoute en dernier le gris de la catégorie « Autres » (`n`
  couleurs + 1).

## Value

un vecteur de codes couleur (HEX).

## Details

Palettes **en bêta** : les valeurs peuvent encore changer. Les palettes
OFCE
([`ofce_palette()`](https://ofce.github.io/ofce/reference/ofce_palette.md))
restent toujours acceptées.

## See also

Other palettes IFE:
[`ife_linetypes()`](https://ofce.github.io/ofce/reference/ife_linetypes.md),
[`ife_palette_autres()`](https://ofce.github.io/ofce/reference/ife_palette_autres.md),
[`ife_palette_div()`](https://ofce.github.io/ofce/reference/ife_palette_div.md),
[`ife_palette_focus()`](https://ofce.github.io/ofce/reference/ife_palette_focus.md),
[`ife_palette_seq()`](https://ofce.github.io/ofce/reference/ife_palette_seq.md),
[`ife_teintes()`](https://ofce.github.io/ofce/reference/ife_teintes.md)

## Examples

``` r
ife_palette(3)
#> [1] "#21606E" "#E39A14" "#B42400"
ife_palette(4, usage = "courbes")
#> [1] "#1D7F8C" "#7D0000" "#A26800" "#622B6F"
ife_palette(5, autres = TRUE)
#> [1] "#21606E" "#E39A14" "#B42400" "#44C0C7" "#8D4B9C" "#B4B1B8"
if (FALSE) { # \dontrun{
ggplot(data, aes(date, valeur, color = serie)) +
  geom_line() +
  scale_color_manual(values = ife_palette(3, usage = "courbes"))
} # }
```
