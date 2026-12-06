# Mise en page du PDF (typst)

Les formats OFCE (wp, pb, blog, ecograph) produisent le PDF avec **typst**, à partir du même
`.qmd` que le HTML. Le HTML se lit en continu ; le PDF a des pages. Ce qui passe bien à l'écran
peut donner un PDF avec des titres orphelins et des demi-pages blanches. À vérifier à chaque
conversion et avant chaque publication.

## Ce que fait déjà le gabarit (ne pas le refaire)

- Légendes de graphiques et de tableaux **au-dessus** du contenu, et collées à lui (`sticky`).
- Un graphique est **insécable** : il ne se coupe jamais entre deux pages et emporte sa légende.
- Les tableaux et les encadrés longs **peuvent** se couper entre deux pages.
- Pas de `\newpage` ni de saut de page forcé, et pas de code typst brut, **sauf** l'enveloppe
  validée pour un tableau markdown à garder d'un bloc et en plus petit (skill `wp-conversion`,
  `references/pieges.md`, section Tableaux). Un problème récurrent se corrige dans le gabarit
  (`ofce-quarto-extensions`), pas document par document.

## Les quatre règles

1. **Un graphique ne se sépare ni de son titre ni de sa source.**
   - Graphique ggplot : la source, la note et la lecture sont **dans l'image** via
     `ofce_caption()` ; le titre est `fig-cap`. Rien à faire.
   - Image importée (PNG, SVG issu de Word, d'Excel…) : ne pas laisser la source dans un paragraphe
     après l'image — au changement de page elle part seule. Mettre image et source **dans la même
     figure** (div), la légende en dernier paragraphe :

     ```markdown
     ::: {#fig-balance}
     ![](images/g01_balance.png){fig-alt="…"}

     *Source* : FAO ; calculs de l'auteure.

     Balance commerciale agricole de la Russie (milliards de dollars)
     :::
     ```

2. **Pas de page à moitié blanche à cause d'un graphique trop grand.** Une figure insécable qui ne
   tient pas dans le reste de la page passe à la page suivante et laisse un trou.
   - `fig-asp: 0.61` par défaut ; réserver `1` aux cartes et `1.4` aux pleines pages voulues.
   - Panneaux multiples (`layout-ncol`, `patchwork`) : au plus 2 × 2 par figure ; au-delà, deux
     figures.
   - Image importée trop haute : `{width="80%"}` sur l'image.
   - Si un graphique doit rester grand, déplacer le paragraphe qui le précède (le texte remplira
     la page) plutôt que de réduire le graphique à l'illisible.
   - Taille différente en PDF seulement : bloc `::: {.content-visible when-format="typst"}` (et
     `unless-format="typst"` pour le HTML).

3. **Pas de titre seul en bas de page.** Un titre de section (`##`, `###`) doit être suivi d'au
   moins un paragraphe de texte avant un graphique ou un tableau. Une section qui commence
   directement par une figure laisse le titre seul quand la figure passe à la page suivante.
   Même règle pour le titre d'un encadré.

4. **Tableaux : pas de légende seule, pas de tableau en miettes.**
   - Un tableau de plus d'une page se coupe : envisager deux tableaux, ou le mettre en annexe.
   - Tableau trop large pour la page : `ofce_hide_col_pdf()` pour masquer des colonnes en PDF
     seulement, ou le scinder (au-delà de 7 colonnes).
   - Un tableau importé en image : interdit (voir `interdits.md`) — le refaire en `{gt}` ou en
     markdown.

## Vérifier

Après `ofceweb::render()` (ou `quarto render`), ouvrir le PDF et parcourir **toutes** les pages,
en cherchant :

- une page qui finit par un titre, ou par une légende sans son contenu ;
- une page remplie à moins des deux tiers alors que le texte continue page suivante ;
- une source ou une note seule en haut de page ;
- un tableau qui déborde de la marge.

Un assistant peut le faire seul : `pdftoppm -r 40 -png document.pdf apercu` produit une vignette
par page, à regarder ensuite ; `pdftotext -layout` permet de repérer les pages presque vides.
