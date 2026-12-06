# Structure d'un EcoGraph

Référence : `_template/20261231_XX_eg/` et `README.md` du dépôt `OFCE/EcoGraph`. Si ce fichier et
le modèle divergent, **le modèle fait foi** : le signaler.

## YAML (version française)

```yaml
---
title: "Les principaux secteurs d'exportation de la France vers les États-Unis"
author:
  - name: Prénom Nom
    email: "prenom.nom@sciencespo.fr"
    affiliation: IFE|OFCE, Sciences Po Paris
    affiliation-url: "https://www.ofce.sciences-po.fr"
description: "…"
date: 2026-11-23
categories: ["Commerce extérieur", "France"]
extraref:
  - texte: "Base de données BACI (IFE-CEPII)"
    lien: "https://www.cepii.fr/…"
lang: fr
urlblog: "https://www.ofce.fr/blog2024/fr/2026/20261123_PC_eg.html"
nb: 8
ecograph: true
image: nofig-ecograph.png
freeze: true
format:
  ecograph-html: default
  ecograph-typst:
    output-file: 20261123_PC_eg.fr.pdf
share:
  pdf: 20261123_PC_eg.fr.pdf
  location: socialshare
  linkedin: true
  bluesky: true
  email: true
  permalink: https://www.ofce.fr/EcoGraph/graphs/2026/20261123_PC_eg/20261123_PC_eg.html
  description: "Les principaux secteurs d'exportation de la France vers les États-Unis"
---

::: {#socialshare}
:::
```

| Champ | Règle |
|---|---|
| `title` | Court (~90 caractères), c'est le titre affiché sur le graphique. Repris dans `share: description`. |
| `author` | Un bloc par auteur. `affiliation` : `IFE|OFCE`, `IFE|CEPII` ou `IFE`, puis l'établissement. |
| `description` | Texte du post sur les réseaux : **295 caractères au maximum** (limite Bluesky), espaces compris. |
| `date` | Date de publication, un lundi, `AAAA-MM-JJ`. Jamais `today`. |
| `categories` | 1 à 3 mots-clés de `ofce::keywords` (colonne `FR`), écrits exactement comme dans la liste. **Ne pas** ajouter « EcoGraph ». |
| `extraref` | Facultatif. Supprimer le bloc s'il ne sert pas (ne pas laisser les exemples). |
| `urlblog` | `https://www.ofce.fr/blog2024/fr/AAAA/AAAAMMJJ_XX_eg.html`, identique en FR et EN. |
| `nb` | Numéro attribué par Anissa ou Deniz. Inconnu → le demander, ne pas deviner. |
| `ecograph`, `format`, `share`, `freeze`, `image` | Repris du modèle, seuls les noms de fichier changent. |

## Les chunks, dans l'ordre

1. **`setup`** (ne pas supprimer) : `library(tidyverse)`, `library(ofce)`,
   `ofce::init_qmd("rinit_ecograph.r")` — et les packages supplémentaires.
2. **Chargement des données** : lecture, format long, colonne `tooltip`, palette.
3. **`nofig-ecograph`** : le graphique.

```r
#| label: nofig-ecograph
#| fig-asp: 0.85
#| fig-alt: "Graphique en barres : …"

titre_qmd <- rmarkdown::metadata$title

g <- data |>
  ggplot(aes(x = date, y = valeur, color = pays)) +
  geom_line(linewidth = 0.6) +
  geom_point_interactive(aes(tooltip = tooltip, data_id = str_c(pays, date)),
                         shape = 21, color = "white", fill = …, size = 1.5) +
  theme(legend.position = "bottom") +          # le thème EcoGraph est déjà posé : theme() seulement
  scale_color_manual(values = pal) +
  scale_ofce_date() +
  labs(title = titre_qmd, subtitle = "*Réalisé par Prénom Nom*", x = NULL, y = "…") +
  ofce_caption(lecture = "…", note = "…", source = "…") +
  ofce::licence_auteur("Prénom Nom", institut_logo = "IFE-OFCE")

ofce::girafy(g)
```

- `institut_logo` : `"IFE"`, `"IFE-OFCE"`, `"IFE-CEPII"` ou `"IFE-OFCE-CEPII"`, selon les auteurs.
- `fig-asp: 0.85` fixe. Pas de `fig-width`/`fig-height`.
- Ne **pas** rappeler `theme_ofce()` (il écraserait le thème EcoGraph) : `theme()` uniquement.
- La lecture (`lecture =`) donne un exemple chiffré **vérifié dans les données**.
- Le texte alternatif décrit le graphique et son message pour une personne qui ne le voit pas.
- En PDF, le titre et le sous-titre du graphique sont masqués par `rinit_ecograph.r` (le gabarit
  les compose lui-même) : c'est normal.
- Versions HTML et PDF différentes seulement si nécessaire : blocs
  `::: {.content-visible when-format="html"}` / `unless-format="html"`.

## Texte d'analyse

```markdown
<br>

::: analyse

Un ou deux paragraphes, ~1 000 caractères, en markdown. Notes : `^[texte de la note]`.

:::
```

## Données

- Fichier fourni par l'auteur : `data/donnees.xlsx` (ou le nom d'origine, sans espaces ni
  accents), lu par `readxl::read_xlsx("data/…", sheet = "…")`.
- Base en ligne (Eurostat, Insee, FRED…) : script `data/donnees.r` qui se termine par `return()`,
  appelé par `sourcoise::sourcoise("data/donnees.r")` ; le cache `data/.sourcoise/` est committé.
  Supprimer `data/donnees.r` du modèle s'il ne sert pas.
- Pas de fichier de plus de 90 Mo.
