# Grille de relecture (au-delà du script)

Cocher chaque point ; noter fichier:ligne pour tout écart.

## Contenu des graphiques

- [ ] Le type de graphique répond à la question posée (évolution → courbes, niveaux → barres,
      répartition → barres empilées, relation → nuage) ; ni camembert ni double axe.
- [ ] Cinq couleurs au plus ; une seule famille de palettes dans le document (IFE ou OFCE) ;
      mêmes séries = mêmes couleurs d'un graphique à l'autre ; pays via `scale_color_pays()`.
- [ ] Source complète avec date de téléchargement ; note et lecture quand elles aident.
- [ ] La **lecture chiffrée** (« En 2024, … ») correspond aux données : la vérifier dans les
      données, pas sur l'image.
- [ ] Axes : unité explicite, `%` dans les graduations si besoin, dates réelles, pas de
      chevauchement d'étiquettes.
- [ ] Pas de titre dans le graphique (sauf EcoGraph, où le titre du YAML **est** le titre).
- [ ] Infobulles en HTML : elles s'affichent, au bon format (virgule en français), un point à la
      fois (`data_id` unique).
- [ ] Barres qui partent de zéro ; échelle log signalée dans la note.

## Tableaux

- [ ] `{gt}` (ou markdown pour du texte), jamais d'image.
- [ ] Unités dans l'en-tête ou la légende ; décimales homogènes par colonne ; négatifs avec signe.
- [ ] Légende (`tbl-cap` ou `: … {#tbl-…}`) et source.

## Texte et structure

- [ ] Chaque figure et tableau est appelé dans le texte (`@fig-…`, `@tbl-…`), dans l'ordre.
- [ ] Titres : pas de niveau sauté, pas de numéro tapé à la main, chaque section commence par du
      texte.
- [ ] Références : toutes citées existent ; pas de référence fantôme dans la liste (sauf
      `nocite` voulu).

## PDF (typst) — page par page

(skill `ife-normes`, `references/pdf-typst.md`)

- [ ] Aucun graphique ou tableau séparé de son titre ou de sa source.
- [ ] Aucun titre seul en bas de page.
- [ ] Pas de demi-page blanche due à un graphique trop haut.
- [ ] Aucun tableau qui déborde ; aucune légende de tableau orpheline.
- [ ] EcoGraph : tient sur une page, lisible.

## Version anglaise

(skill `ife-normes`, `references/langue.md` ; skill `ecograph`, `references/anglais.md`)

- [ ] Tout ce qui se lit est en anglais : titre, description, axes, légende, infobulles,
      caption, étiquettes, `fig-alt`, texte.
- [ ] Nombres : point décimal, `3.8%`, `Q3 2026`, `€12bn`.
- [ ] Mots-clés : colonne `EN` de `ofce::keywords`.
- [ ] Texte d'analyse fourni par l'auteur (pas une traduction automatique non relue).

## Dépôt

- [ ] Données et cache `sourcoise` présents et à committer ; rien de plus de 90 Mo.
- [ ] Pas de fichier parasite à committer (`.Rhistory`, `Rplots.pdf`, `.docx` d'origine une fois
      la conversion validée, `_site/` hors EcoGraph).
- [ ] EcoGraph : `_freeze/` du post à jour (rendu local fait après la dernière modification).
