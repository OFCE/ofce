# Couleurs IFE de mise en avant (bêta)

Une série mise en avant (couleur vive, libellé en gras), les autres en
gris.

## Usage

``` r
ife_palette_focus()
```

## Value

un vecteur nommé : `serie`, `contexte`, `libelles`.

## See also

Other palettes IFE:
[`ife_linetypes()`](https://ofce.github.io/ofce/reference/ife_linetypes.md),
[`ife_palette()`](https://ofce.github.io/ofce/reference/ife_palette.md),
[`ife_palette_autres()`](https://ofce.github.io/ofce/reference/ife_palette_autres.md),
[`ife_palette_div()`](https://ofce.github.io/ofce/reference/ife_palette_div.md),
[`ife_palette_seq()`](https://ofce.github.io/ofce/reference/ife_palette_seq.md),
[`ife_teintes()`](https://ofce.github.io/ofce/reference/ife_teintes.md)

## Examples

``` r
f <- ife_palette_focus()
f["serie"]
#>     serie 
#> "#7D0000" 
if (FALSE) { # \dontrun{
ggplot(data, aes(date, valeur, group = pays,
                 color = pays == "FRA")) +
  geom_line() +
  scale_color_manual(values = c(`TRUE` = f[["serie"]], `FALSE` = f[["contexte"]]),
                     guide = "none")
} # }
```
