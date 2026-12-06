# Version anglaise d'un EcoGraph

Règles générales de localisation : skill `ife-normes`, `references/langue.md`. Ici, ce qui est
propre à l'EcoGraph.

## Le fichier

`<nom>.en.qmd`, dans le même dossier que `<nom>.qmd`, copié du `.qmd` français **une fois celui-ci
terminé**, puis :

| Champ / élément | Version anglaise |
|---|---|
| `title`, `share: description` | titre anglais (~90 caractères) |
| `description` | anglaise, ≤ 295 caractères |
| `categories` | colonne `EN` de `ofce::keywords`, orthographe exacte (« Monetary policy », pas « Monetary Policy ») |
| `lang` / `french` | `lang: en` et `french: false` |
| `image` | `nofig-ecograph-en.png` |
| label du chunk | `nofig-ecograph-en` (sinon la vignette française est écrasée) |
| `output-file`, `share: pdf` | `<nom>.en.pdf` |
| `permalink` | `…/<nom>.en.html` |
| `urlblog`, `nb`, `date`, `extraref` (liens) | identiques au français (traduire seulement les `texte`) |
| `subtitle` | `"*By Prénom Nom*"` |

`rinit_ecograph.r` passe déjà en anglais les intitulés de `ofce_caption()` (Reading, Note, Source)
et les noms de mois quand `lang: en`.

## Dans le graphique : tout ce qui se lit

C'est là que les versions anglaises échouent le plus souvent (un `.en.qmd` qui n'a changé que le
YAML garde axes, infobulles et caption en français). Passer en revue :

- `labs()` : axes ; `subtitle` ;
- `ofce_caption()` : `lecture`, `note`, `source` ;
- étiquettes de données (`geom_text`, `annotate`), libellés de légende et de facteurs, noms de pays ;
- colonne `tooltip` (construite dans le chunk de données : la reconstruire en anglais) ;
- **nombres** : `decimal.mark = "."`, `big.mark = ","`, `%` collé ; ne pas utiliser `fmt_val()` ni
  `fmt_pct()`, qui forcent la virgule ; chercher `decimal.mark = ","` codé en dur ;
- dates et trimestres (`T3 2026` → `Q3 2026`) ;
- unités (`Md€` → `€bn`, `Md$` → `$bn`) ;
- `fig-alt`.

Le plus propre : une variable `en <- identical(rmarkdown::metadata$lang, "en")` dans le chunk de
données, et les libellés en `if (en) "…" else "…"`, pour que les deux fichiers gardent le même code.

## Le texte d'analyse

Il est **écrit par l'auteur** : pas de traduction automatique publiée. S'il manque, laisser en
tête du bloc `::: analyse` :

```markdown
<!-- TEXTE ANGLAIS À FOURNIR PAR L'AUTEUR -->
```

et le mettre dans le message à l'auteur. Les éléments courts du graphique (axes, légende, caption)
peuvent être traduits par l'assistant, **à faire valider par l'auteur**.
