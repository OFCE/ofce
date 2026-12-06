# Graphique fait sous Excel : vérifier, pas fabriquer

Règle de base : on fait les graphiques en ggplot2. Un graphique Excel est **toléré** s'il respecte
**toutes** les règles ci-dessous, pour qu'il ne se distingue pas d'un graphique ggplot dans la
même publication.

## Ce que l'assistant fait, et ne fait pas

- **Il ne fabrique pas de graphique Excel** et ne retouche pas celui de la personne : pas de
  création ou de modification de graphique dans un `.xlsx` (openpyxl, VBA, macro), pas de pas-à-pas
  dans les menus d'Excel pour le corriger.
- **Il peut le vérifier** : dire, règle par règle, ce qui ne va pas.
- **Il propose de le refaire en R**, aux normes IFE, si la personne lui donne ses données.

Si on lui demande de faire ou de corriger un graphique Excel, répondre en substance :

> Je ne fais pas de graphique sous Excel, mais je peux vérifier le tien et te dire ce qui ne va
> pas par rapport aux normes IFE. Si tu veux que je le fasse, donne-moi tes données (le fichier
> Excel suffit, avec un onglet propre et une ligne d'en-tête) et je le fais en R, aux normes IFE :
> c'est presque toujours plus rapide que de corriger un graphique Excel, et il sera interactif sur
> le site.

Pour un EcoGraph, pas de discussion : le graphique se fait en R (skill `ecograph`), le graphique
Excel ne sert que de modèle.

## Comment évaluer un graphique Excel

1. **Le fichier `.xlsx`** (le plus fiable) : un `.xlsx` est une archive zip ; les graphiques sont
   dans `xl/charts/chartN.xml`. Les lire sans rien modifier :

   ```r
   tmp <- tempfile(); unzip("fichier.xlsx", exdir = tmp)
   charts <- list.files(file.path(tmp, "xl", "charts"), "^chart.*\\.xml$", full.names = TRUE)
   x <- readLines(charts[1], warn = FALSE) |> paste(collapse = "")
   ```

   À y chercher : type (`c:pieChart`, `c:pie3DChart`, `c:bar3DChart`… → refus ; `c:lineChart`,
   `c:barChart`), **double axe** (deux `c:valAx`, ou un second groupe de séries sur un axe
   secondaire), titre (`c:title` hors `c:valAx`/`c:catAx` → titre incrusté), couleurs des séries
   (`a:srgbClr val="…"` à comparer à la palette ; `a:schemeClr` = couleurs par défaut d'Excel),
   polices (`latin typeface="…"` ; `+mn-lt` ou `+mj-lt` = police du thème, donc Calibri ou
   Aptos par défaut → non conforme), quadrillage vertical (`c:majorGridlines` dans `c:catAx`/
   `c:dateAx`), position de la légende (`c:legendPos val="b"`), épaisseur des traits (`a:ln w=`,
   en EMU : 19050 = 1,5 pt), axe des valeurs qui ne part pas de zéro pour des barres
   (`c:min`).
2. **Une image** (PNG, SVG, capture) : la regarder et passer les règles une à une ; signaler ce qui
   ne peut pas se vérifier sur l'image (codes couleur exacts, police exacte, présence des données).
3. **Rendre un rapport court**, sans rien modifier : une ligne par règle non respectée, avec la
   valeur attendue (« police Calibri → Arimo », « couleurs par défaut d'Excel → palette IFE ou
   OFCE », « double axe : refusé, voir `interdits.md` »). Puis la proposition de le refaire en R.

## Les règles (toutes obligatoires)

**Données et livraison**

1. Le fichier `.xlsx` est fourni **avec les données** (onglet dédié, en-têtes sur une seule ligne,
   pas de cellules fusionnées), pas seulement l'image : les données sont publiées avec le graphique.
2. Export en **SVG** (de préférence) ou PNG d'au moins 2 000 px de large ; jamais une capture
   d'écran.
3. Proportions : largeur/hauteur ≈ 1,6 (ratio 0,61), ou 1,18 (0,85) pour un EcoGraph.

**Forme**

4. Police **Arimo** (à défaut Arial, dont elle reprend les métriques) partout, texte en gris très
   foncé ; aucune autre police.
5. **Pas de titre** dans l'image (il est dans la légende du document) — sauf EcoGraph.
6. Fond blanc ou transparent, **pas de bordure** de zone de graphique, pas d'ombre, pas de 3D, pas
   de dégradé.
7. Quadrillage : lignes horizontales seules, gris clair, fines ; pas de quadrillage vertical.
8. Couleurs : palette IFE ou OFCE avec les **codes hexadécimaux exacts** (`couleurs.md`), dans
   l'ordre de la palette ; pas les couleurs par défaut d'Excel.
9. Courbes : trait de 1,5 pt environ ; marqueurs ronds pleins si la série a peu de points.
10. Légende **en bas** (ou étiquettes directes en bout de courbe), sans cadre.

**Contenu**

11. Axe des dates : années complètes, pas d'étiquette inclinée ; série annuelle placée en début
    d'année.
12. Unités dans le libellé d'axe (« en % du PIB ») et « % » dans les graduations si l'axe est en
    pourcentage.
13. Nombres à la française : virgule décimale, espace des milliers (paramètres régionaux FR).
14. Ni camembert, ni double axe, ni barres qui ne partent pas de zéro (`interdits.md`).
15. **Sous l'image, en texte** dans le document (pas dans l'image) : *Lecture*, *Note*,
    *Source* (avec date de téléchargement), comme le ferait `ofce_caption()`.
16. Texte alternatif (`fig-alt`) conseillé : le message en une ou deux phrases.

## Intégration dans le `.qmd`

```markdown
![Légende du graphique](figures/nom_court.svg){#fig-nom_court fig-alt="…"}

*Lecture* : … *Note* : … *Source* : …, téléchargé le JJ/MM/AAAA.
```

Si la personne garde son graphique Excel conforme, l'assistant peut l'intégrer au `.qmd` (c'est
une image, pas un graphique à fabriquer). Le graphique reste statique (pas d'infobulles) : c'est
l'autre bonne raison de passer à ggplot.
