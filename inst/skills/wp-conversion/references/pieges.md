# Ce que pandoc laisse mal, et comment corriger

Liste tirée des conversions réelles (working paper `wp-sl-agriculturerusse`, converti depuis Word en
novembre 2026). Passer chaque point en revue.

## 1. Renvois en dur → renvois croisés

Word écrit « (graphique 2) », « voir tableau 3.1 », « encadré 4 ». Quarto numérote tout seul : un
numéro en dur devient faux dès qu'on ajoute ou déplace une figure.

| Dans le Word | Dans Quarto |
|---|---|
| `(graphique 2)` | `(@fig-prixmondiaux)` |
| `(tableau 1)` | `(@tbl-achats)` |
| `(encadré 1)`, `voir encadré 4` | `(@tip-soutien)`, `voir @tip-exportations` |
| `(cf. section 2)` | `(cf. @sec-sanctions)` |
| `(graphiques 10-11-12-13)` | `(graphiques [-@fig-tauxdirecteur; -@fig-change; -@fig-tauxcredit; -@fig-credit])` |
| renvoi vers une **autre page** (annexes → corps) | lien : `[graphique 15](index.html#fig-change)` (les renvois `@` ne traversent pas les fichiers) |

- Chaque cible a un label : `{#fig-…}`, `{#tbl-…}`, `{#sec-…}` sur le titre, `#tip-…` sur l'encadré.
  Labels courts, minuscules, sans accents.
- Après rendu : chercher `?@` dans le HTML ; chaque occurrence est un renvoi cassé.

## 2. Figures

Pandoc produit `![](media/image3.png){fig-alt="Graphique 1 : …"}`, souvent précédé d'un paragraphe en
gras « **Graphique 1 – Titre** » et suivi d'un paragraphe « *Source* : … ».

À obtenir :

```markdown
::: {#fig-balance}
![](images/g01_balance_commerciale.png){fig-alt="Balance commerciale agricole de la Russie, 2000-2025 : …"}

*Source* : FAO ; calculs de l'auteure. Accédé le 29/09/2026.

Balance commerciale en produits agricoles de la Fédération de Russie (milliards de dollars)
:::
```

- **Le titre en gras devient la légende** (dernier paragraphe du div, ou `![Légende](…){#fig-…}`
  s'il n'y a pas de source) ; supprimer le paragraphe en gras et le numéro (« Graphique 1 – »).
- **`fig-alt` sans numéro** : il décrit le contenu (« Graphique 1 : » ne sert à rien à l'oral).
- **La source dans la figure** (div ci-dessus), pas dans un paragraphe à part : sinon elle peut
  partir seule sur la page suivante du PDF.
- **Images à reprendre** :
  - titre ou source **incrustés dans l'image** → recadrer l'image (ils sont dans la légende et la
    source) ;
  - image de petite taille (moins de ~900 px de large, souvent une vignette collée dans Word) →
    redemander l'original ou réexporter à ≥ 2× la taille d'affichage ;
  - marges blanches autour du graphique → recadrer, sinon le graphique paraît petit et laisse du
    blanc dans le PDF.
- Graphiques côte à côte : `::: {layout-ncol="2"}` (2 × 2 au plus par bloc).

## 3. Tableaux

Pandoc transforme les tableaux Word en tableaux markdown, avec un titre en gras au-dessus.

- **Titre en gras → légende** : `: Titre du tableau {#tbl-achats}` juste **sous** le tableau
  (syntaxe pandoc ; Quarto l'affiche au-dessus).
- **Trop large pour la page** : abréger les intitulés de colonne (« Évolution 2023/2025 » →
  « Évol. 2023/2025 », « Produites localement » → « Locales ») et ajouter une **note** qui
  explicite les abréviations (`*Note* : « Locales » : machines produites localement ; …`).
- **Largeurs de colonnes** : dans un tableau markdown, la longueur des tirets de la ligne de
  séparation fixe la largeur relative (`|:------------------------|---------:|`) : allonger la
  première colonne (libellés), raccourcir les colonnes de chiffres.
- **Alignement** : libellés à gauche (`:--`), chiffres à droite (`--:`).
- **Tableau qui ne doit pas être coupé, en plus petit dans le PDF** : l'envelopper ainsi (forme
  utilisée et validée dans `wp-sl-agriculturerusse`) :

  ````markdown
  ```{=typst}
  #block(breakable: false, width: 100%)[
  #set text(size: 0.9em, hyphenate: false)
  #set par(justify: false)
  ```

  | … tableau … |
  |:--|--:|

  : Légende du tableau {#tbl-achats}

  *Note* : …

  ```{=typst}
  ]
  ```
  ````

  Le HTML ignore les blocs `{=typst}`. À réserver aux tableaux qui posent problème, pas à tous.
- **Tableau avec beaucoup de chiffres ou issu d'Excel** : mieux vaut le refaire en `{gt}` à partir
  des données (skill `ife-normes`, tableaux).
- **Recopier les chiffres** : les vérifier contre le Word (pandoc déplace parfois des cellules
  fusionnées). Le signaler à l'auteur dans le récapitulatif.
- Négatifs avec le signe moins, pas de cellules fusionnées ni vides pour espacer.

## 4. Encadrés

Une zone encadrée Word devient du texte ordinaire. La reconstruire en callout référençable :

```markdown
::: {#tip-soutien .callout-tip}
## Le soutien public à l'agriculture russe

Texte de l'encadré…
:::
```

Et le renvoi : `(@tip-soutien)`.

## 5. Libellés français des renvois

Le format wp met `graphique`/`tableau` comme préfixes, mais pas les titres de légende ni les
encadrés. Ajouter dans l'en-tête d'`index.qmd` (sinon « Figure 1 », « Tip 1 ») :

```yaml
language:
  crossref-fig-title: "Graphique"
  crossref-fig-prefix: "graphique"
  crossref-tbl-title: "Tableau"
  crossref-tbl-prefix: "tableau"
  crossref-tip-title: "Encadré"
  crossref-tip-prefix: "encadré"
```

Working paper en anglais : `Figure`/`Table`/`Box`.

## 6. Texte

- **Notes de bas de page** : pandoc les convertit bien (`^[…]` ou `[^1]`) ; vérifier qu'elles ne
  contiennent pas de renvoi en dur.
- **Petites sources et notes** sous un graphique ou un tableau en plus petit :
  `::: {style="font-size: 0.85em;"}` … `:::`.
- **Gras et italique parasites** : Word met souvent en gras des paragraphes entiers ou des espaces
  (`** **`) : nettoyer.
- **Titres** : `##` pour les sections (le titre du document est le seul niveau 1), sans sauter de
  niveau ; pas de numéro tapé à la main (« 1.2 ») ; une section commence par du texte, pas par une
  figure.
- **Équations** : Word (OMML) → pandoc produit du LaTeX `$…$` ; vérifier les indices et les
  équations numérotées (`$$ … $$ {#eq-nom}`, renvoi `@eq-nom`).
- **Listes** : vérifier qu'elles n'ont pas été aplaties en paragraphes commençant par « – ».
- **Espaces insécables** avant `:`, `;`, `%`, `?`, `!` en français : pandoc les garde en général ;
  ne pas les supprimer.
- **Résumé bilingue** : `abstract: |` avec le résumé français, puis un paragraphe
  `**Summary.** …` pour l'anglais.

## 7. YAML

- `date` fixe `AAAA-MM-JJ` ; supprimer `date-modified: last-modified` ou `date: today`.
- `nocite: "@*"` seulement si toutes les références du `.bib` doivent apparaître.
- Ne pas toucher à `format`, `format-links`, `version`, `draft` (gérés par `ofceweb`).
