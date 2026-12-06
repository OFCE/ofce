---
name: ecograph
description: Crée ou met aux normes un EcoGraph de l'IFE (graphique de la semaine) dans le dépôt OFCE/EcoGraph — dossier graphs/AAAA/AAAAMMJJ_XX_eg/, versions française et anglaise (.qmd et .en.qmd), YAML, graphique ggplot avec titre, ofce_caption, licence_auteur et girafy, texte d'analyse, données via sourcoise. Sait reprendre une soumission mal construite — ancien format GraphOftheWeek_Relecture, fichier Word, script R autonome, fichier Excel, simple image PNG — et produit la liste de ce qui manque à demander à l'auteur. À utiliser dès qu'on parle d'EcoGraph, de graphique de la semaine, de soumission ou de relecture d'un EcoGraph, ou de sa version anglaise.
metadata:
  author: IFE / OFCE
  version: "0.1"
---

# EcoGraph : créer ou mettre aux normes

L'EcoGraph est le graphique de la semaine de l'IFE : un graphique, un titre, une description
courte et un texte d'analyse, publié le lundi sur le site, LinkedIn et Bluesky. **L'image circule
seule** : titre, lecture, source et signature doivent tenir dedans.

Ce skill s'appuie sur le skill `ife-normes` (graphiques, couleurs, interdits, langue) : le
charger aussi.

Le dépôt de référence est **`OFCE/EcoGraph`** (son `README.md` fait foi pour la structure).
L'ancien dépôt `OFCE/GraphOftheWeek_Relecture` est abandonné en 2027 : on ne crée plus rien
dedans, on en convertit les fichiers.

## Le résultat attendu

```
graphs/2026/20261123_PC_eg/
├── 20261123_PC_eg.qmd        ← version française
├── 20261123_PC_eg.en.qmd     ← version anglaise (même dossier)
├── data/                     ← données, scripts sourcoise, cache .sourcoise/ (committé)
├── nofig-ecograph.png        ← vignette FR, écrite par girafy() au rendu
└── nofig-ecograph-en.png     ← vignette EN
```

- Nom : `AAAAMMJJ` = date de publication (un **lundi**), initiales de l'auteur **en majuscules**,
  suffixe `_eg`. Un dossier préfixé `_` est un brouillon (ignoré au rendu).
- Partir **toujours** du modèle `_template/20261231_XX_eg/` : le copier, renommer les deux `.qmd`,
  remplacer `20261231_XX_eg` partout (`output-file`, `share: pdf`, `permalink`, `urlblog`) et
  l'année dans `permalink`.

YAML champ par champ, chunks, règles du graphique : [references/structure.md](references/structure.md).

## Procédure

1. **Identifier ce qu'on a reçu** et suivre la recette correspondante dans
   [references/soumissions.md](references/soumissions.md) : ancien `.qmd` GraphOftheWeek, pull
   request, Word (texte, parfois code ou traduction collés), script R autonome, Excel, PNG seul.
2. **Inventorier** : titre, auteur(s) et institution, date de publication et numéro (`nb`), données,
   code du graphique, description (≤ 295 caractères), texte d'analyse (~1 000 caractères),
   texte alternatif, mots-clés, liens « Voir aussi », version anglaise. Ce qui manque va dans le
   message à l'auteur (étape 8), **on n'invente pas** : ni données, ni chiffres, ni numéro.
3. **Créer le dossier** depuis le modèle et remplir le YAML.
4. **Mettre les données en place** dans `data/` : fichier local lu par `readxl`, ou script
   `sourcoise` si les données viennent d'une base en ligne.
5. **Écrire le graphique** dans le chunk `nofig-ecograph` en respectant l'ordre et les règles
   d'`ife-normes`, avec les particularités EcoGraph (titre dans le graphique, `fig-asp: 0.85`,
   `licence_auteur()`). Signaler à l'auteur tout interdit trouvé (camembert, double axe…) et ce
   qu'on a fait à la place.
6. **Version anglaise** : voir [references/anglais.md](references/anglais.md). Le texte d'analyse
   anglais vient de l'auteur.
7. **Rendre et vérifier** chaque version seule :
   `quarto render graphs/2026/20261123_PC_eg/20261123_PC_eg.qmd` (puis `.en.qmd`). Contrôler le HTML
   (infobulles, titre sur deux lignes au plus, rien qui déborde) et le PDF (une page, lisible).
   Puis lancer le skill `ife-check` sur le dossier.
8. **Rendre compte** : ce qui a été fait, ce qui a été changé par rapport à la soumission et
   pourquoi, et un **message prêt à envoyer à l'auteur** listant ce qui manque ou doit être validé
   (données, traduction, texte alternatif, chiffres de la lecture).
9. Committer avec le post : le dossier, `data/.sourcoise/` et `_freeze/` (la CI n'exécute aucun R).
   **Ne pas committer ni pousser sans l'accord de la personne.**

## Règles qui ne se discutent pas

- Le titre du YAML **est** le titre du graphique (`labs(title = titre_qmd)`) : court, ~90
  caractères, deux lignes au plus. C'est l'exception à la règle « pas de titre dans le graphique ».
- Label du chunk graphique `nofig-ecograph` (`nofig-ecograph-en` en anglais), jamais `fig-` :
  pas de « Graphique 1 », et `girafy()` écrit la vignette sous ce nom.
- `ofce_caption()` (lecture, note, source) et `licence_auteur()` sur chaque graphique.
- Texte d'analyse en markdown dans le bloc `::: analyse`, pas de `cat()`.
- `freeze: true` : jamais `false` (la CI ne rend que depuis `_freeze/`).
- Code et données sont publiés avec le graphique : **sans les données, pas de publication**.
