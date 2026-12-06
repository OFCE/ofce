# Bibliographie (BibTeX)

## Le dispositif

- Un fichier **`references.bib`** à la racine du projet (à côté de `index.qmd`), déclaré dans le
  YAML : `bibliography: references.bib`.
- Citation dans le texte : `[@cle]` → (Auteur, 2024) ; `@cle` → Auteur (2024) ;
  `[@cle, p. 12]` ; plusieurs : `[@cle1; @cle2]` ; année seule : `[-@cle]`.
- **Le style est fixé par le format** (wp, pb, blog : `revue-francaise-de-gestion.csl`). Ne pas
  ajouter de `csl:` dans le YAML.
- La liste des références se place en fin de document sous `## Références {.unnumbered}` (modèle
  du working paper). `nocite: "@*"` affiche toutes les entrées du `.bib`, même non citées : à
  n'utiliser que si c'est voulu (bibliographie de fond).
- Citer une figure, un tableau, une section : `@fig-…`, `@tbl-…`, `@sec-…` (même syntaxe, mais ce
  ne sont pas des références bibliographiques).

## Les clés

- Forme : `nomAAAA` en minuscules, sans accents (`blanchard2023`) ; homonymes : `blanchard2023a`,
  `blanchard2023b` ; plusieurs auteurs : premier auteur seulement.
- Une clé est **unique** dans le fichier et **ne change plus** une fois citée.

## Les entrées

| Type | Pour | Champs à renseigner |
|---|---|---|
| `@article` | article de revue | `author`, `title`, `journal`, `year`, `volume`, `number`, `pages`, `doi` |
| `@book` | ouvrage | `author` ou `editor`, `title`, `publisher`, `year` |
| `@incollection` | chapitre d'ouvrage collectif | `author`, `title`, `booktitle`, `editor`, `publisher`, `year`, `pages` |
| `@techreport` (`@report`) | working paper, rapport, policy brief | `author`, `title`, `institution`, `type` (« Document de travail »), `number`, `year`, `url` |
| `@misc` / `@online` | page web, base de données, billet | `author`, `title`, `year`, `url`, `urldate` |

- **Auteurs** : `Nom, Prénom and Nom, Prénom` (le séparateur est `and`, jamais la virgule seule).
  Institution comme auteur : double accolade `{{Banque centrale européenne}}`.
- **Majuscules à protéger** dans les titres anglais : `{Russian}`, `{COVID}`, `{France}` — sinon le
  style les met en minuscules.
- **Accents** : écrire en UTF-8 directement (`é`, pas `{\'e}`).
- **DOI** sans préfixe (`10.1088/2515-7620/ac97d2`), plutôt qu'une URL ; `url` pour ce qui n'a pas
  de DOI.
- Documents OFCE/IFE/CEPII : `institution = {OFCE}` (ou IFE, CEPII), `type`, `number` — le site
  donne une notice BibTeX en bas de chaque publication récente (« Citer »).

## Récupérer ou convertir une bibliographie

- **Depuis un gestionnaire de références** (Zotero, Mendeley, EndNote, JabRef…) : utiliser
  l'outil de la personne, sans en recommander un ; tous exportent au format BibTeX. Exemple avec
  Zotero : clic droit sur la collection → *Exporter* → format BibTeX (ou *Better BibTeX*, qui garde
  des clés stables) ; dans RStudio en mode Visual, *Insert → Citation* lit Zotero et ajoute
  l'entrée au `.bib` tout seul.
- **Par DOI** : RStudio Visual, *Insert → Citation → From DOI* ; ou `rbibutils`/doi2bib en ligne.
- **Depuis LaTeX** : reprendre le `.bib` tel quel ; `\cite{a}` → `[@a]`, `\citet{a}` → `@a`,
  `\citep{a,b}` → `[@a; @b]`, `\citeauthor{a}` → `@a` reformulé, `\citeyear{a}` → `[-@a]`.
- **Depuis Word** (bibliographie tapée à la main) : créer une entrée par référence de la liste,
  puis remplacer chaque appel « (Dupont, 2020) » du texte par `[@dupont2020]`. Vérifier qu'aucune
  référence n'est citée sans entrée, ni listée sans être citée.

## Vérifications

- Le rendu signale les clés manquantes (`WARNING: Citeproc: citation … not found`) : à zéro.
- Pas de doublon (même DOI sous deux clés).
- Les champs obligatoires du type sont présents (sinon la notice s'affiche tronquée).
