# Données : sourcoise / source_data()

Le détail fait foi dans le skill `blog-data-scripts` et dans le manuel
<https://ofce.github.io/ofce/articles/source_data.html>. L'essentiel :

- **Tout téléchargement** (Insee, Eurostat, DBnomics, FRED, BCE, FMI…) vit dans un script
  `data/<nom>.r` qui se termine par `return(objet)` ; le `.qmd` l'appelle :
  `donnees <- source_data("data/<nom>.r")`.
- Pourquoi : si l'API tombe, le rendu repart du dernier cache au lieu d'échouer ; le rendu est
  instantané ; le cache (`.sourcoise/`) est **committé**, donc les coauteurs et la CI ont les
  mêmes données.
- Chemins **relatifs au script** à l'intérieur du script.
- Fichier local (xlsx, csv) lu par un script : `track = list("fichier.xlsx")` pour invalider le
  cache quand il change. Lu directement dans le `.qmd` : `readxl::read_xlsx("data/…")`, pas besoin
  de sourcoise.
- Données figées à la publication (EcoGraph, WP publié) : pas de `lapse` ; données de conjoncture à
  suivre : `lapse = "day"`.
- Date de téléchargement pour la caption :
  `sourcoise::sourcoise_meta("data/<nom>.r")$data_date`.
- Préparer les données (format long, colonne `tooltip`) dans le chunk de chargement, pas dans le
  chunk du graphique.
