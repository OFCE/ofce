# Champs YAML, un par un

Sources : modèles `ofceweb::setup_wp()` / `setup_pb()`, `ofce::setup_blog()`, modèle EcoGraph ;
guides <https://ife.eco/help/>. Si un modèle a changé, **le modèle fait foi** : le signaler.

## Working paper (et policy brief)

`_quarto.yml` :

```yaml
title: "Titre du document de travail"
date: "2026-11-20"
author:
  - name: "Prénom Nom"
    email: "prenom.nom@sciencespo.fr"
    affiliation: "OFCE, Sciences Po Paris"
    affiliation-url: "https://www.ofce.fr"
  - name: "Deuxième Autrice"
    email: "…"
    affiliation: "CEPII"
    affiliation-url: "https://www.cepii.fr"
lang: fr
institution: ofce
institut: ife-ofce
keywords: [salaires, valeur ajoutée]
jel: [E25, J30]
comments:
  hypothesis: true
```

`index.qmd` :

```yaml
---
title: "Titre du document de travail"
subtitle: "Sous-titre éventuel"
abstract: |
  Résumé (environ 150 mots).

  **Summary.** English abstract, if any.
thanks: |
  Remerciements, affichés en note sous le titre.
---
```

| Champ | Contenu | Remarques |
|---|---|---|
| `title` | Titre | **Même valeur** dans les deux fichiers. |
| `subtitle` | Sous-titre | `index.qmd` ; facultatif. |
| `date` | `"AAAA-MM-JJ"` | Date de mise en ligne prévue ; jamais `today`. |
| `author` | Liste | **Uniquement dans `_quarto.yml`.** Ordre = ordre de signature. |
| `lang` | `fr` / `en` | `ofceweb::setup_wp(lang = "en")` pour un WP anglais. |
| `institution` | `ofce`, `cepii` ou `ife` | L'institution qui **porte** la publication (classement sur le site). |
| `institut` | `ife`, `ife-ofce`, `ife-cepii`, `ife-ofce-cepii` | Le **logo** du PDF (co-marquage). Distinct de `institution`. |
| `keywords` | Liste | Mots-clés libres du document (ceux de la notice). |
| `jel` | Liste | Codes JEL en majuscules : `[E25, J30]`. |
| `abstract` | Bloc `|` | ~150 mots ; résumé anglais en second paragraphe `**Summary.**`. |
| `thanks` | Bloc `|` | Remerciements, financements. |
| `comments: hypothesis` | `true` / `false` | `true` pendant la relecture en staging. |
| `bibliography` | `references.bib` | Dans `index.qmd` ; ne pas ajouter `csl:`. |

**Ne pas modifier** : `version`, `draft`, `project`, `website` (sauf `other-links` pour ajouter
une page), `citation`, `ofce_wp`/`ofce_pb`, `stage-target`, `format`, `format-links`. Le numéro et
l'adresse définitive sont attribués à l'enregistrement (`ofceweb::registry_request()`), puis
écrits par `setup_wp()`.

## Billet de blog

```yaml
---
title: "Titre du billet"
date: 2026-11-20
author:
  - name: Prénom Nom
    url: https://www.ofce.sciences-po.fr/ofce/chercheurs1.php
    affiliation: IFE
    affiliation-url: https://www.ife.eco
categories: ["Conjoncture", "France"]
description: "Chapeau du billet, affiché dans la vignette du menu."
image: image.jpg
bibliography: references.bib
---
```

| Champ | Remarques |
|---|---|
| `date` | Fixe. Le modèle `setup_blog()` met `date: today` : **le remplacer**. |
| `categories` | 3 au plus, `ofce::keywords`. |
| `description` | Le chapeau : deux ou trois phrases. |
| `image` | Vignette du billet (fichier dans le dossier du billet). |
| `affiliation` | À changer seulement si l'auteur n'est pas de l'IFE. |
| `comments: hypothesis: true` | Pour la relecture. |

## EcoGraph

Voir le skill `ecograph`, `references/structure.md` (description ≤ 295 caractères, `nb`,
`urlblog`, catégories sans « EcoGraph »…).

## Erreurs fréquentes

| Symptôme | Cause |
|---|---|
| `YAML parse error` | deux-points non protégé dans une valeur (`title: Inflation : le retour`) → guillemets |
| Auteur en double ou disparu | auteurs mis dans `index.qmd` au lieu de `_quarto.yml` |
| Date qui change à chaque rendu | `today` / `last-modified` |
| Catégorie orpheline sur le site | mot-clé hors `ofce::keywords` ou mal orthographié |
| Mauvais logo sur le PDF | `institut` confondu avec `institution` |
