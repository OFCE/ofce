## OFCE 1.3.50

* Nouvelles palettes IFE (design system, en bêta), sur le modèle des palettes
OFCE : `ife_palette()` (barres ou courbes, avec gris « Autres » en option),
`ife_palette_seq()` (pétrole ou ambre), `ife_palette_div()`,
`ife_palette_focus()`, `ife_palette_autres()`, `ife_palette_ref()`,
`ife_teintes()` (les 25 teintes) et, pour une lecture en noir et blanc,
`ife_linetypes()` et `ife_shapes()`. Jusqu'au nombre de couleurs du design
system, ce sont ses couleurs exactes ; au-delà, elles sont interpolées.
* Sept nouveaux skills pour les assistants IA dans `inst/skills/` (en français),
installés par `install_assistant_skills()` : `ife-ai` (point d'entrée : orientation
et vérification de l'environnement), `ife-normes` (normes IFE/OFCE :
données, ordre de construction des graphiques, couleurs IFE et OFCE, tableaux
gt, BibTeX, versions anglaises, PDF typst, ce qui est refusé), `ecograph`
(créer ou mettre aux normes un EcoGraph, y compris depuis Word, Excel, script R
ou image), `wp-conversion` (Word/LaTeX vers working paper Quarto),
`metadonnees-qmd` (YAML), `github-publication` (GitHub et circuit de mise en
ligne) et `ife-check` (contrôle de conformité, avec le script
`scripts/ife_check.R`).
* `install_assistant_skills()` : nouvelles cibles `"agents"` (`~/.agents/skills/`,
lu par Posit Assistant, Mistral Vibe et Codex), `"gemini"` (`~/.gemini/skills/`,
Antigravity CLI) et `"all"` (agents + Claude Code + Antigravity) ; `dest` accepte
plusieurs dossiers.
* Nouveau skill `ife-graphs` : applique `ofce-graphs` en préférant les palettes
IFE (design system, en bêta) ; palettes OFCE en alternative.

## OFCE 1.3.49

* `theme_ofce()` : l'interlignage de `plot.caption` est ramené à 0,9 avec
`marquee = "munch"` et `marquee = FALSE` (il était à 1,25), comme avec
`marquee = TRUE`. Les légendes ont ainsi le même interlignage quel que soit
le moteur de texte.
* `rinit_ecograph.r` : ne remplace plus les éléments texte du thème (ce qui
changeait leur classe et perdait le style, dont l'interlignage de la
caption) mais modifie seulement leurs champs (marges, interlignage du
titre) ; fonctionne donc avec `ofce.marquee = TRUE`, `"munch"` ou `FALSE`.
Corrige l'appel à `marquee::element_md()`, inexistant, qui faisait échouer
le script. Suppression du bloc `opts_chunk$set()` dupliqué. Moteur marquee
par défaut, police Arimo (`ofce.base_family`) et caption en taille fixe
6,5 pt (multipliée par `scale_font_typst` en sortie typst), comme dans le
Graph of the Week. Reprend aussi les options `ofce.licence.*` et les
marges (`plot.margin`) du webblog. Ce fichier sert de référence : les copies
du webblog et du Graph of the Week en sont des copies conformes.
* `{munch}` : la correction de `licence_auteur()` (1.3.48) lit indifféremment
la colonne `img_data` (munch >= 0.0.5) ou `img_path` (versions antérieures) ;
elle reste donc compatible avec `{munch}` 0.0.4 (version CRAN), d'où
`munch (>= 0.0.4)` dans `DESCRIPTION`.

## OFCE 1.3.48

* `licence_auteur()` : correction de `logo_scale`, sans effet avec `{munch}` >= 0.0.5
(la colonne image des chunks est passée de `img_path` à `img_data`). Ajout de
tests, et `{munch}` (>= 0.0.5.1) est requis dans `DESCRIPTION`.

## OFCE 1.3.44 (dev)

* `scale_ofce_date()` ne provoque plus d'erreur « Can't merge the `axis.text.x`
theme element » quand le thème OFCE est défini comme thème global
(`theme_set(theme_ofce(marquee = TRUE))`, cf. `rinit_gow.r` du webblog) :
`ofce_theme_patch()` retombe maintenant sur l'élément équivalent du thème
global au lieu d'un `element_text()` générique, ce qui préserve la classe
`element_marquee`/`element_md` de l'élément lors de la fusion des thèmes. Un
`element_blank` global n'est pas patché (pas de champ modifiable). Au
passage, les appels ggplot2 non qualifiés de `scale_ofce_date()`
(`waiver()`, `scale_x_date()`, `expansion()`, `guides()`, `guide_axis()`)
sont désormais qualifiés en `ggplot2::`, ils ne dépendent plus de
l'attachement de ggplot2.


* Nouveau skill `ofce-graphs` dans `inst/skills/` : guide les assistants IA pour produire des graphiques conformes aux normes OFCE/IFE (`theme_ofce()`, `ofce_caption()`, palettes pays `scale_color_pays()`, axes de dates `scale_ofce_date()`, interactivité ggiraph via `girafy()`/`tabsetize()`, provenance `sourcoise`), avec références et exemples tirés des derniers documents de travail. Installé par `install_assistant_skills()`.

* `install_assistant_skills()` accepte deux nouvelles cibles : `to = "claude"` (copie vers `.claude/skills/` du projet) et `to = "claude_user"` (vers `~/.claude/skills/`), pour Claude Code ; le format des skills (Agent Skills) étant commun aux assistants.

* `install_assistant_skills()` installe les skills Posit Assistant embarqués dans le package (`inst/skills/`) vers le dossier utilisateur (`~/.posit/assistant/skills/`, défaut) ou le dossier projet (`.posit/assistant/skills/` avec `to = "project"`), pour que les assistants appliquent automatiquement les conventions maison (scripts de données `source_data()`, etc.).

* `theme_ofce()`/`theme_ofce_void()` acceptent `marquee = "munch"`, une troisième
option de rendu riche (markdown) du texte, basée sur `{munch}` plutôt que sur
`{marquee}`. `{marquee}` s'appuie sur l'API de glyphes de R (>= 4.3), non
supportée par le device SVG de `{ggiraph}` : le texte y est alors redessiné
comme des polygones/rasters (SVG beaucoup plus volumineux, plus lent, et
source d'avertissements « la définition du groupe a échoué » avec des images
qui disparaissent). `{munch}` a été conçu par les auteurs de `{ggiraph}` pour
produire à la place du texte SVG natif. `marquee = TRUE` reste la solution
historique (texte de meilleure qualité hors `{ggiraph}`) ; pour un graphique
destiné à `girafy()`/`ggiraph::girafe()`, préférer `marquee = "munch"`.

## OFCE 1.3.43

* **Changement de défaut** : l'option `ofce.marquee` passe de `FALSE` à
`TRUE`. `theme_ofce()` utilise donc par défaut `{marquee}` pour le rendu du
texte (titre, sous-titre, caption, titres d'axes...) plutôt que du texte
simple. Pour revenir à l'ancien comportement, `options(ofce.marquee = FALSE)`
(ou `theme_ofce(marquee = FALSE)` graphique par graphique).

* `ofce_caption()` (et `ofce_caption_ggplot()`/`ofce_caption_gt()`) tiennent
compte du nouveau mode `"munch"` : pas de wrapping manuel du texte (comme pour
`marquee = TRUE`), mais sans la traduction `^x^`/`~x~` -> `{.sup x}`/`{.sub x}`,
propre à la syntaxe `{marquee}` et non comprise par `{munch}`.

* tabsetize accepte des listes de paramètres qui s'appliquent à chaque graphique.

* girafy peut recevoir les paramètres o, r, s

## OFCE 1.3.39

* `ofce_tab_options()` accepte l'argument `typst_width`, la largeur du tableau
en sortie typst, en % de la largeur du texte. Les largeurs demandées par
`gt::cols_width()` ne survivent pas à la conversion vers typst : la largeur
passée est répartie entre les colonnes visibles en respectant leurs proportions.
Sans effet dans les autres formats.

* `ofce_tab_options()` pose la pile de polices des tableaux par l'option
`table.font.names` (le singulier `table.font.name` ne fonctionnait que par
correspondance partielle des arguments) et, avec la nouvelle option
`ofce.tab.font.names`, n'y met que des polices réelles : les familles génériques
CSS de `gt::default_fonts()` ("sans-serif", "system-ui") déclenchaient un
avertissement typst à chaque tableau.

* ajustement des tailles de caption dasn les ggplot (plus grands)

## OFCE 1.3.38

* Plusieurs petits budgs corrigés

* Les noms de mois en français ou en anglais sont maintenant hardcodés plutôt que passant par le locale système. 
Cela évite des erreurs sur certaines plateformes.

## OFCE 1.3.37

* `setup_wp()` est maintenant dans le package `{ofceweb}`.

## OFCE 1.3.36

* `girafy()` peut maintenant générer des graphiques qui n'ont pas le même aspect ratio sur mobile et desktop.

## OFCE 1.3.35

* ajout dans `get_icons()` et `get_flags` d'options pour sortir du md et des icones en png

## OFCE 1.3.34

* ajout de `get_icons()` et `get_flags` pour obtenir des svg d'emojis et drapeaux, et faciliter leur intégration dans les tooltips

## OFCE 1.3.33

* ajout de `licence_auteur()` pour placer la licence CC-by , l'auteur et le logo ofce sur les graphiques

## OFCE 1.3.32

* `margin_download_file()` est l'équivalent de `margin_download()` pour un fichier de données (ou Excel) est est maintenant à bord. 
Les données ne sont pas dans la page (mais dans un dossier spécifique) ce qui évite de faire des pages trop grosses avec cette fonction.

## OFCE 1.3.31

* modification des palettes de couleur pays (assez radical)
* `scale_color_pays()` prend un argument `values` pour mettre des exceptions (un pays dont la couleur n'est pas celle de la palette) 

## OFCE 1.3.30

* `licence_auteur()` ajoute sur la droite du graphique un grob avec la licence CC by 4.0 , l'auteur, l'annee et le logo OFCE


## OFCE 1.3.29

* `save_object()` et `load_object` généralisent la fonction de sauvegarde des graphes et marche pour les tableaux.

## OFCE 1.3.28

* corrections tellement mineures qu'on se demande encore pourquoi un incrément même mineur

## OFCE 1.3.27

* la fonction `ofce_caption()` fonctionne maintenant pour les graphiques et les gt tables (oui, les gt tables) et ce avec la même syntaxe ce qui n'est pas un petit exploit (merci qui ?)
* les fonctions d'aide aux tableaux sont à bord (`ofce_tab_options()`, `ofce_row_bold()` et plein d'autres)

## OFCE 1.3.26

* `setup_quarto()` copie maintenant `www` et son contenu dans le dossier
* check la version de `quarto` de façon plus précise et cohérente

## OFCE 1.3.25

* ajout de `fmt_val()`, `fmt_mds()` et `fmt_pct()`

## OFCE 1.3.24

* quelques fonctions pour les (échelles x) de date sont à bord

## OFCE 1.3.23

* `tabsetize()`, `margin_download()` et `girafy()` sont à bord

## OFCE 1.3.22

* nouvelle fonction ggplot logo_ofce() qui ajoute un logo de l'OFCE au graphique

## OFCE 1.3.21

* ajout de `setup_graph` et du template pour le graphique ofce
* réglages de theme_ofce

## OFCE 1.3.20

* modification marginale de `tabsetize` (ajout d'une option, comportement différent en pdf et html)

## OFCE 1.3.19

* ajout de `pathify`

## OFCE 1.3.18

* ajout de `tabsetize` et `tabsetize2`

## OFCE 1.3.17

* init_qmd peut prendre sustématiquement le rinit.r dans le dossier du qmd (option local=TRUE)

## OFCE 1.3.16

* ofce dans ocfe_caption fonctionne comme attendu

## OFCE 1.3.15

* corrections de bugs dans `init_qmd()` (réécriture)

## OFCE 1.3.14

* corrections de bug dont `init_qmd()` et `board()`

## OFCE 1.3.13

* `source_data()` a son propre package `{sourcoise}`, qui est importé dans `{ofce}`.

## OFCE 1.3.12

* ajout de `bd_read()` et `bd_write()` pour l'accès à Azure

## OFCE 1.3.11

* modification de ofce_caption (traduit marquee)

## OFCE 1.3.10

* ajustement de theme_ofce et theme_ofce_void

## OFCE 1.3.9

* `marquee` passe en version 1.0, modification de `ofce_caption` pour en tenir compte (wrap = 0)

## OFCE 1.3.9

* `ofce_caption` : Ajout de *Champ* et options par défaut.

## OFCE 1.3.8

* `rinit.r` : Modification du mode chargement des packages pour vérifier l'installation des packages du rinit, installer les packages manquants au besoin, et les charger.

## OFCE 1.3.7

* `ofce_caption()` : Ajout d'une option auteurs pour calcul des auteurs plutôt que calcul OFCE (notamment pour les publications externes pour lesquels la responsabilité de l'OFCE n'est pas engagée)

## OFCE 1.3.6

* `source_data()` : fonctionne avec une nouvelle option src_in, qui relativise tout au répertoire qui contient le fichier source et le qmd, 
les données sont cachés dans ce répertoire. Destiné au blog et permet de déplacer les données avec le post.

## OFCE 1.3.5

* `source_data()` : les métadonnées sont dasn un fichier séparé et en json (facilite git)

## OFCE 1.3.4

* `source_data()` : correction de plusieurs bugs

## OFCE 1.3.3

* `source_data()` tracke des fichiers et peut *unfreezer* un qmd
* ajout de `source_data_refresh()`

## OFCE 1.3.2

* `source_data()` utilise un id unique pour chaque utilisateur, pour ne pas déclencher de conflits dans github
* `source_data()` accepte des arguments passés au source exécuté.

## OFCE 1.3.1

* `source_data()` utilise maintenant `fs` pour les fichiers - ce qui doit être plus robuste.

## OFCE 1.3.0

* ajout de `source_data()`, et de `source_data_status()`

## OFCE 1.2.1

* corrections de bugs 

## OFCE 1.2.0
  
* ajout de `ofce_caption()` ; ajout de `scale_ofce_date()`

* corrections de bugs mineurs

## OFCE 1.1.0

* documentation et vignettes

## OFCE 1.0.0

* première version avec notamment les fonctions :

** `theme_ofce()`
** `setup_quarto()`
** `setup_wp()`

