# Graphiques : règles détaillées

Complète les skills `ofce-graphs` (référence des fonctions `{ofce}`) et `ife-graphs` (couleurs IFE) ; `ofce-graphs` fait foi pour les détails
d'API. En cas de contradiction entre les deux, le signaler.

## Avant de coder

- **Quel message ?** Un graphique répond à une question. Choisir la forme d'après elle :
  évolution → courbes ; comparaison de niveaux → barres (horizontales si les libellés sont longs) ;
  répartition → barres empilées à 100 % ; relation → nuage de points ; écart à une référence →
  barres divergentes.
- **Format long** : `pivot_longer()` avant `ggplot()`. Les libellés en clair (noms de pays, de
  séries) se font dans les données ou dans `scale_*(labels = )`, pas dans dix `annotate()`.
- **Dates** : de vraies dates (`<date>`, lubridate), même pour une série annuelle
  (`ymd(str_c(annee, "-01-01"))`). Dates Excel numériques : `as.Date(x, origin = "1899-12-30")`.

## Ordre de construction

```
données → geoms → thème → scales → guides → annotate → labs → caption → girafy()
```

- **geoms** : `geom_line(linewidth = 0.5–1)` + `geom_point(shape = 21, color = "white",
  stroke = 0.25–0.5)` pour marquer les vraies observations ; versions `*_interactive` pour les
  infobulles.
- **thème** : `theme_ofce()` (ou rien s'il est déjà posé par `init_qmd()`), puis `theme()` pour les
  ajustements, en `rel()`.
- **scales** : couleurs (une seule `scale_color_manual(aesthetics = c("color", "fill"))` si les deux
  sont mappés), `scale_ofce_date()` pour un axe de dates (graduations majeures tous les 5 ans,
  mineures chaque année), unités dans les libellés d'axe (`labels = ~ str_c(fmt_val(.x, 0), " %")`).
- **guides** : légende en bas, sur une ligne si possible ; mieux encore, **étiquettes directes** en
  bout de courbe et `show.legend = FALSE`.
- **annotate** : événements, seuils, flèches — avec parcimonie.
- **labs** : `x = NULL` pour un axe de dates ; `y` explicite avec l'unité. **Pas de `title`** (sauf
  EcoGraph).
- **caption** : `ofce_caption(source, note, lecture, champ, code, dpt)`. Les intitulés « Source : »,
  « Note : », « Lecture : » sont ajoutés automatiquement. Donner la date de téléchargement des
  données (`sourcoise::sourcoise_meta()`), le dernier point (`dpt`), et le lien vers le code
  (`code = "github.com/OFCE/…"`) quand le dépôt est public.

## Interactivité

- L'infobulle se construit **dans les données** (colonne `tooltip`), formatée en français :
  `str_c("<b>", pays, "</b><br>", fmt_val(taux), " %")`.
- `data_id` identifie **un point unique** (`str_c(serie, date)`) ; sinon toutes les séries
  s'allument ensemble au survol.
- Calque transparent `geom_point_interactive(color = "transparent", hover_nearest = TRUE)` pour
  survoler toute la courbe.
- Fin du chunk : `girafy(r = 1.5)` ; `tabsetize(liste_de_graphiques)` dans un chunk
  `#| results: asis` pour des onglets (HTML) / une liste (PDF) ; `{patchwork}` pour plusieurs
  panneaux sous une seule caption.

## Formats

- `fig-asp: 0.61` par défaut, `1` pour un carré ou une carte, `1.4` pour une pleine page A4,
  `0.85` dans un EcoGraph.
- Cartes et mises en page minimales : `theme_ofce_void()`.
- Export hors Quarto (présentation) : `graph2png()` / `graph2svg()`.

## Après le graphique

- Proposer les données : `downloadthis::download_this()` ou `margin_download()` (vérifier qu'elle
  existe dans le `rinit.r` du projet).
- Rendre, puis **vérifier le HTML** : une erreur de chunk ne fait pas échouer `quarto render` ;
  chercher `?@fig-` et `Error` dans la sortie.
