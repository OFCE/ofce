# Graphique fait sous Excel : quand l'accepter

Règle de base : on fait les graphiques en ggplot2. Un graphique Excel est **toléré** s'il respecte
**toutes** les règles ci-dessous, pour qu'il ne se distingue pas d'un graphique ggplot dans la
même publication.

Avant de lister les corrections à faire, dire à la personne, franchement : *refaire le graphique en
ggplot à partir de ses données est presque toujours plus rapide que de mettre un graphique Excel
aux normes* — et l'assistant peut le faire pour elle. Il suffit de fournir le fichier Excel avec
les données (un onglet propre, une ligne d'en-tête).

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

Le graphique reste statique (pas d'infobulles) : c'est l'autre bonne raison de passer à ggplot.
