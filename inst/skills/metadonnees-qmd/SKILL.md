---
name: metadonnees-qmd
description: Remplit et vérifie l'en-tête YAML (métadonnées) d'une publication IFE/OFCE en Quarto — working paper, policy brief, billet de blog, EcoGraph — titre, date, auteurs et affiliations, résumé, mots-clés (ofce::keywords), codes JEL, institution/institut, langue, description, commentaires Hypothes.is ; dit quels champs l'auteur peut modifier, dans quel fichier (_quarto.yml ou index.qmd), et lesquels ne se touchent pas. À utiliser quand un chercheur demande « que mettre dans le YAML », « où mettre les auteurs », « quels mots-clés », « quelle date », ou quand un rendu échoue sur l'en-tête.
metadata:
  author: IFE / OFCE
  version: "0.1"
---

# Les métadonnées d'une publication (YAML)

L'en-tête YAML décrit la publication : il alimente la page web, le PDF, la notice
bibliographique et la base des contenus du site. Ce skill couvre **ce que l'auteur remplit**. Les
manifestes et la déclaration dans la base des contenus sont gérés par l'équipe web : ne pas les
créer ni les modifier.

Expliquer à la personne, pour chaque champ, ce qu'il produit (« le titre apparaît en haut de la
page et sur la couverture du PDF »), et remplir avec elle ; ne rien inventer (numéro, date de
publication, coauteurs) : demander.

## Règles communes

- **`date` : une date fixe `AAAA-MM-JJ`, entre guillemets dans `_quarto.yml`.** Jamais `today`,
  `now` ni `last-modified` : la date changerait à chaque rendu, la publication « rajeunirait » à
  chaque correction et sa citation serait fausse. Supprimer `date-modified: last-modified` s'il est
  présent (l'historique des versions va dans `news.qmd`).
- **Mots-clés** (`categories` pour blog et EcoGraph) : **trois au plus**, pris dans
  `ofce::keywords` (colonne `FR`, ou `EN` pour un document en anglais), orthographe exacte.
- **Auteurs** : un bloc par personne, prénom et nom complets, adresse institutionnelle.
- **Langue** : `lang: fr` ou `lang: en`, cohérente avec le texte.
- **Guillemets** : mettre entre guillemets droits toute valeur qui contient `:`, `#`, `'` ou
  commence par `[`, `{`, `@`, `*`.
- Les commentaires YAML (`# …`) peuvent rester ; ne pas laisser de valeurs d'exemple
  (« Prénom Nom », « mot-clé 1 », `YYYY-MM-DD`).

## Par type de publication

Détail champ par champ : [references/champs.md](references/champs.md).

| Type | Où | À remplir par l'auteur | Géré par `{ofceweb}`, ne pas toucher |
|---|---|---|---|
| **Working paper** | `_quarto.yml` | `title`, `date`, `author`, `lang`, `institution`, `institut`, `keywords`, `jel`, `comments` | `version`, `draft`, `project`, `website: site-url`, `citation`, `ofce_wp`, `stage-target`, `format` |
| | `index.qmd` | `title` (même valeur), `subtitle`, `abstract`, `thanks`, éventuellement `keywords`/`jel` | `format`, `format-links` |
| **Policy brief** | idem WP (`pb_series`, `institut: ife` par défaut) | idem WP | idem, avec `ofce_pb` |
| **Billet de blog** | en-tête du `.qmd` | `title`, `date`, `author` (`name`, `url`, `affiliation`, `affiliation-url`), `categories`, `description`, `image`, `bibliography` | `format`, `institution` |
| **EcoGraph** | en-tête de chaque `.qmd` | voir le skill `ecograph` | `ecograph`, `format`, `share`, `freeze` |

Le policy brief est en cours de documentation : en cas de doute, suivre le working paper et le
signaler.

## Vérifier

- Le document se rend (`ofceweb::render()` pour WP/PB) sans erreur de YAML.
- Le titre est identique dans `_quarto.yml` et `index.qmd` (WP, PB).
- Aucun auteur dans `index.qmd` (WP, PB) : `setup_wp()` les déplacerait.
- Le skill `ife-check` contrôle ces points automatiquement.
