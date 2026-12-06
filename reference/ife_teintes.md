# Les 25 teintes du design system IFE (bêta)

Six familles (pétrole, rouge, violet, vert, ambre, neutre) en quatre ou
cinq teintes, de 100 (clair) à 400 ou 500 (foncé). Les teintes 100 et
200 sont réservées aux aplats larges (barres, aires, cartes) ; les
teintes 300 et plus aux courbes et marqueurs.

## Usage

``` r
ife_teintes(famille = names(.ife$teintes), teinte = NULL)
```

## Arguments

- famille:

  une ou plusieurs familles ; toutes par défaut.

- teinte:

  une ou plusieurs teintes (`100` à `500`) ; toutes par défaut.

## Value

un vecteur nommé de codes couleur (HEX), noms de la forme
`"petrole-300"`.

## See also

Other palettes IFE:
[`ife_linetypes()`](https://ofce.github.io/ofce/reference/ife_linetypes.md),
[`ife_palette()`](https://ofce.github.io/ofce/reference/ife_palette.md),
[`ife_palette_autres()`](https://ofce.github.io/ofce/reference/ife_palette_autres.md),
[`ife_palette_div()`](https://ofce.github.io/ofce/reference/ife_palette_div.md),
[`ife_palette_focus()`](https://ofce.github.io/ofce/reference/ife_palette_focus.md),
[`ife_palette_seq()`](https://ofce.github.io/ofce/reference/ife_palette_seq.md)

## Examples

``` r
ife_teintes("petrole")
#> petrole-100 petrole-200 petrole-300 petrole-400 
#>   "#96DCF8"   "#44C0C7"   "#1D7F8C"   "#21606E" 
ife_teintes(teinte = 300)
#> petrole-300   rouge-300  violet-300    vert-300   ambre-300  neutre-300 
#>   "#1D7F8C"   "#B42400"   "#8D4B9C"   "#5F7F00"   "#A26800"   "#757378" 
ife_teintes("rouge", 400)
#> rouge-400 
#> "#7D0000" 
```
