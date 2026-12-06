# Tableaux avec {gt}

Documentation humaine : <https://ofce.github.io/ofce/articles/tableaux.html>.

## Principes

- **`{gt}`** pour tout tableau de chiffres. Markdown seulement pour un petit tableau de texte.
  **Jamais de capture d'écran.**
- Comme pour ggplot : préparer un tibble qui a déjà la forme du tableau final (lignes, colonnes,
  ordre), puis `gt()`. Après `gt()`, plus de manipulation de données.
- Noms de colonnes simples dans les données, libellés en clair avec `cols_label()` : on corrige,
  harmonise et traduit dans le `.qmd`.
- Chunk : `#| label: tbl-nom_court` et `#| tbl-cap:` (la légende, au-dessus du tableau, renvoi
  `@tbl-…`).

## Squelette

```r
tab |>
  gt(rowname_col = "pays") |>
  tab_spanner(label = "Croissance du PIB, en %", columns = c(`2025`, `2026`, `2027`)) |>
  cols_label(pays = "") |>
  ofce_fmt_decimal(decimals = 1) |>        # virgule décimale, espace des milliers
  ofce_row_bold(row = pays == "Zone euro") |>
  ofce_spanners_bold() |>
  tab_source_note(md("*Sources* : Eurostat, prévisions IFE.")) |>
  ofce_tab_options()                       # polices, tailles, filets OFCE (HTML et typst)
```

| Helper `{ofce}` | Rôle |
|---|---|
| `ofce_tab_options()` | Options de mise en forme OFCE ; **à appeler en dernier** |
| `ofce_fmt_decimal(columns, decimals = 1)` | `fmt_number()` à la française |
| `ofce_align_decimal(columns)` | Formate et aligne sur la virgule |
| `ofce_row_bold(row)` / `ofce_row_italic(row)` | Ligne en gras / italique |
| `ofce_spanners_bold()` | Spanners en gras |
| `ofce_cols_fill(columns)` | Fond de colonne (ex. années de prévision) |
| `ofce_hide_col_pdf(col)` | Masque une colonne en PDF seulement (tableau trop large) |

## Règles (design system IFE)

- **Unités** dans la légende ou l'en-tête (« en % », « en Md€ »), jamais dans chaque cellule.
- **Nombres** : virgule décimale, espace pour les milliers (1 250,5), alignés à droite, même nombre
  de décimales dans une colonne.
- **Négatifs** : signe moins, jamais le rouge seul.
- **Données manquantes** : « n.d. » avec une note (`sub_missing(missing_text = "n.d.")`), pas de
  cellule vide.
- **Pas de cellules vides pour espacer, pas de fusion évitable** : `tab_row_group()`, spanners.
- **Source** : `tab_source_note()` ; notes : `tab_footnote()`.
- Au-delà de 7 colonnes, envisager deux tableaux (lecture sur téléphone).

Version anglaise : `ofce_fmt_decimal()` et `ofce_align_decimal()` forcent la virgule ; utiliser
`fmt_number(dec_mark = ".", sep_mark = ",")` (voir `langue.md`).
