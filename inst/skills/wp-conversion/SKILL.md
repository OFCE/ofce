---
name: wp-conversion
description: Convertit un document existant (Word .docx, LaTeX .tex, Google Docs exporté, PDF avec ses sources) en working paper ou policy brief Quarto conforme aux normes IFE/OFCE — index.qmd, _quarto.yml, references.bib, dossier images/ — avec renvois croisés @fig-/@tbl-/@sec-, encadrés, tableaux, légendes, bibliographie et un PDF typst bien mis en page. À utiliser quand un chercheur veut « passer son texte en Quarto », « mettre son working paper au format », importer un docx ou un tex dans un dépôt wp-…, ou quand une conversion déjà faite rend mal (renvois « Graphique 3 » en dur, figures sans légende, PDF mal paginé).
metadata:
  author: IFE / OFCE
  version: "0.1"
---

# Convertir un document en working paper Quarto

Le but : qu'un chercheur qui ne connaît ni Quarto ni git obtienne un working paper **que l'équipe
web accepterait tel quel**. Faire le travail, et expliquer au fur et à mesure ce qu'on fait et
pourquoi, en termes simples.

À charger aussi : `ife-normes` (graphiques, tableaux, bibliographie, PDF), `metadonnees-qmd`
(YAML), `github-publication` (enregistrer et mettre en ligne).

**Confidentialité** : un working paper non publié ne doit pas sortir de l'ordinateur du chercheur.
Travailler avec un assistant intégré à RStudio/Positron ou en local, jamais en copiant le texte dans
une interface web.

## Point de départ

Le dépôt `OFCE/wp-initiales-motcle` existe, cloné, avec un projet RStudio, et
`ofceweb::setup_wp()` a été lancé (il installe `index.qmd`, `_quarto.yml`, `annexes.qmd`,
`news.qmd`, `_extensions/`, `.github/`). Sinon, guider la personne : skill `github-publication`
et <https://ife.eco/help/publications/working-paper.html>. **On ne crée pas ces fichiers à la
main** : on remplit ceux du modèle.

## Procédure

1. **Convertir le texte brut** avec pandoc, dans un dossier de travail :
   - Word : `pandoc source.docx -t markdown --wrap=none --extract-media=. -o brouillon.md`
   - LaTeX : `pandoc source.tex -t markdown --wrap=none --citeproc=false -o brouillon.md`
     (reprendre le `.bib` d'origine tel quel).
2. **Ranger** : images dans `images/` avec des noms courts et parlants (`g01_balance.png`, pas
   `image3.png`) ; données et scripts éventuels dans `data/` ; le `.docx`/`.tex` d'origine reste à la
   racine le temps de la relecture, puis s'enlève (ou `.gitignore`).
3. **Métadonnées** : titre, auteurs, date, résumé, mots-clés, JEL, remerciements → YAML, selon le
   skill `metadonnees-qmd` (titre dans les deux fichiers, auteurs dans `_quarto.yml` seulement).
4. **Corps du texte** dans `index.qmd`, annexes dans `annexes.qmd`. Corriger tout ce que pandoc
   laisse mal : liste complète dans [references/pieges.md](references/pieges.md) — renvois en dur,
   légendes en gras, images sans label, encadrés, tableaux, notes, équations.
5. **Bibliographie** : `references.bib` et citations `[@cle]` (skill `ife-normes`,
   `references/bibtex.md`). Une bibliographie Word tapée à la main se reconstruit entrée par entrée.
6. **Figures** : garder les images d'origine (le texte est validé), mais à la bonne qualité et sans
   titre ni source incrustés (voir `pieges.md`). Si l'auteur fournit données et code, proposer de les
   refaire en ggplot (skill `ife-normes`) — sans l'imposer pour une première version.
7. **Rendre** avec `ofceweb::render()` (pas le bouton Render) et vérifier :
   - zéro `?@fig-`, `?@tbl-`, `?@sec-` dans le HTML (renvoi cassé) ;
   - zéro avertissement `Citeproc: citation … not found` ;
   - **le PDF page par page** (skill `ife-normes`, `references/pdf-typst.md`) : pas de graphique
     séparé de son titre ou de sa source, pas de titre seul en bas de page, pas de demi-page
     blanche, pas de tableau qui déborde.
8. **Faire relire le rendu par la personne** (section suivante) et corriger ce qu'elle signale.
9. Lancer le skill `ife-check`, puis expliquer à la personne comment **committer et pousser**
   (skill `github-publication`). Ne pas committer à sa place sans son accord.

## La relecture du rendu par la personne

L'assistant vérifie ce qu'il peut (renvois, citations, PDF converti en images avec `pdftoppm`),
mais c'est la personne qui voit le mieux son document. Après le premier rendu complet, lui
**demander explicitement** de parcourir le HTML (`_site/index.html`) et le PDF page par page, et
lui donner cette liste, en termes simples :

**Sur les graphiques**
- flou, pixelisé, ou texte trop petit pour être lu ;
- titre ou source écrits deux fois (dans l'image et dans la légende) ;
- graphique coupé, déformé ou mal recadré ;
- numéro qui ne suit pas l'ordre, ou renvoi qui affiche `?@fig-…` au lieu de « graphique 3 » ;
- légende, unité ou source manquante.

**Sur les pages du PDF**
- graphique ou tableau séparé de son titre ou de sa source (sur deux pages) ;
- titre de section seul en bas de page ;
- grand blanc (une demi-page vide avant un graphique) ;
- tableau qui déborde de la page, colonnes illisibles, ou tableau coupé sans raison ;
- encadré, équation ou note de bas de page mal affiché ; caractères remplacés par des carrés.

**Comment le signaler** : un seul message, une ligne par anomalie, avec **où** (numéro de page du
PDF, ou numéro de graphique / tableau / section) et **ce qui ne va pas**. Par exemple :
« p. 7 : le graphique 4 est en haut de la page 8, son titre est resté en bas de la page 7 » ;
« tableau 2 : la dernière colonne sort de la page ». Si l'assistant accepte les images, une
capture de la page aide.

Ensuite, pour chaque anomalie : corriger selon `ife-normes` (`references/pdf-typst.md`) et
[references/pieges.md](references/pieges.md), **rendre de nouveau**, vérifier la page concernée, et
dire à la personne ce qui a été changé (« graphique 4 réduit : `fig-asp` 0,6 au lieu de 0,8 »).
Une correction de mise en page en déplace souvent d'autres : refaire un tour de relecture du PDF
entier à la fin.

## Ce qu'on rend à la personne

- le working paper qui se rend sans erreur (HTML et PDF) ;
- un récapitulatif court : ce qui a été converti, ce qui a été modifié pour tenir dans le PDF
  (intitulés de colonnes abrégés, images recadrées…), ce qu'elle doit **vérifier** (chiffres des
  tableaux recopiés, légendes, ordre des figures) ;
- les points laissés ouverts (figure illisible à refaire, référence introuvable).
