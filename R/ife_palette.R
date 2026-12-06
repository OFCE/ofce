# Palettes du design system IFE (bêta) -------------------------------------
#
# Valeurs issues du design system IFE (maquette de septembre 2026), encore
# marquées « proposition à valider » : elles peuvent changer. Les fonctions
# gardent leur nom et leurs arguments ; seules les valeurs suivraient.

.ife <- list(
  barres  = c("#21606E", "#E39A14", "#B42400", "#44C0C7", "#8D4B9C"),
  courbes = c("#1D7F8C", "#7D0000", "#A26800", "#622B6F", "#5F7F00", "#4C4851"),
  autres  = "#B4B1B8",
  ref     = "#29242F",
  seq = list(
    petrole = c("#96DCF8", "#44C0C7", "#1D7F8C", "#21606E", "#29242F"),
    ambre   = c("#FDD7A6", "#E39A14", "#A26800", "#663900")
  ),
  div = c("#7D0000", "#B42400", "#FFBBA9", "#E3E2E4", "#96DCF8", "#1D7F8C", "#21606E"),
  focus = c(serie = "#7D0000", contexte = "#B4B1B8", libelles = "#757378"),
  teintes = list(
    petrole = c(`100` = "#96DCF8", `200` = "#44C0C7", `300` = "#1D7F8C", `400` = "#21606E"),
    rouge   = c(`100` = "#FFBBA9", `200` = "#FA512E", `300` = "#B42400", `400` = "#7D0000"),
    violet  = c(`100` = "#EBCBF2", `200` = "#C68BD3", `300` = "#8D4B9C", `400` = "#622B6F"),
    vert    = c(`100` = "#DBEAAC", `200` = "#AAC044", `300` = "#5F7F00", `400` = "#344C00"),
    ambre   = c(`100` = "#FDD7A6", `200` = "#E39A14", `300` = "#A26800", `400` = "#663900"),
    neutre  = c(`100` = "#E3E2E4", `200` = "#B4B1B8", `300` = "#757378", `400` = "#4C4851",
                `500` = "#29242F")
  )
)

# n couleurs à partir d'ancres : si n ne dépasse pas leur nombre, on prend des
# ancres régulièrement espacées (les vraies couleurs du design system) ; au-delà,
# on interpole dans l'espace Lab en gardant les extrémités (et le centre, si
# demandé et n impair) exactement.
.ife_interpole <- function(ancres, n, centre = NULL) {
  k <- length(ancres)
  if (n <= k) return(ancres[round(seq(1, k, length.out = n))])
  pal <- toupper(grDevices::colorRampPalette(ancres, space = "Lab")(n))
  pal[c(1, n)] <- ancres[c(1, k)]
  if (!is.null(centre) && n %% 2 == 1) pal[(n + 1) / 2] <- centre
  pal
}

.ife_n <- function(n, defaut) {
  if (is.null(n)) return(defaut)
  if (!is.numeric(n) || length(n) != 1 || is.na(n) || n < 1 || n != round(n)) {
    cli::cli_abort("{.arg n} doit être un nombre entier positif.")
  }
  as.integer(n)
}

#' Palette IFE pour séries catégorielles (bêta)
#'
#' Couleurs du design system IFE, à prendre **dans l'ordre**. Deux jeux selon
#' l'usage : `"barres"` (barres, aires : cinq couleurs au plus) et
#' `"courbes"` (courbes et points : six couleurs, plus foncées, lisibles en
#' trait fin). Au-delà, regrouper les séries en « Autres »
#' ([ife_palette_autres()]), mettre une série en avant ([ife_palette_focus()])
#' ou passer en facettes.
#'
#' Palettes **en bêta** : les valeurs peuvent encore changer. Les palettes
#' OFCE ([ofce_palette()]) restent toujours acceptées.
#'
#' @param n nombre de couleurs (2 par défaut).
#' @param usage `"barres"` (défaut) ou `"courbes"`.
#' @param autres si `TRUE`, ajoute en dernier le gris de la catégorie
#'   « Autres » (`n` couleurs + 1).
#'
#' @return un vecteur de codes couleur (HEX).
#' @family palettes IFE
#' @export
#'
#' @examples
#' ife_palette(3)
#' ife_palette(4, usage = "courbes")
#' ife_palette(5, autres = TRUE)
#' \dontrun{
#' ggplot(data, aes(date, valeur, color = serie)) +
#'   geom_line() +
#'   scale_color_manual(values = ife_palette(3, usage = "courbes"))
#' }
ife_palette <- function(n = 2, usage = c("barres", "courbes"), autres = FALSE) {
  usage <- match.arg(usage)
  n <- .ife_n(n, 2L)
  pal <- .ife[[usage]]
  if (n > length(pal)) {
    cli::cli_warn(c(
      "La palette IFE {.val {usage}} compte {length(pal)} couleurs : {n} demandées.",
      "i" = "Regroupez des séries en « Autres » ({.code autres = TRUE}), mettez une série en avant ({.fn ife_palette_focus}) ou passez en facettes.",
      "i" = "Pour une grandeur ordonnée : {.fn ife_palette_seq} ou {.fn ife_palette_div}."
    ))
    n <- length(pal)
  }
  pal <- pal[seq_len(n)]
  if (isTRUE(autres)) pal <- c(pal, .ife$autres)
  pal
}

#' Gris IFE de la catégorie « Autres » et de la série de référence (bêta)
#'
#' @return `ife_palette_autres()` : le gris clair des séries regroupées en
#'   « Autres » ; `ife_palette_ref()` : l'anthracite d'une série de référence
#'   (à tracer plus épaisse, sans marqueur).
#' @family palettes IFE
#' @export
#'
#' @examples
#' ife_palette_autres()
#' ife_palette_ref()
ife_palette_autres <- function() .ife$autres

#' @rdname ife_palette_autres
#' @export
ife_palette_ref <- function() .ife$ref

#' Palette IFE séquentielle, du faible au fort (bêta)
#'
#' Pour une grandeur ordonnée (taux, carte de chaleur) : du clair au foncé.
#' `"petrole"` est la palette principale ; `"ambre"` sert pour une seconde
#' mesure placée à côté d'une carte en pétrole. Jusqu'à 5 couleurs en pétrole
#' (4 en ambre), ce sont exactement des couleurs du design system ; au-delà,
#' elles sont interpolées entre celles-ci.
#'
#' @param n nombre de couleurs (5 par défaut).
#' @param famille `"petrole"` (défaut) ou `"ambre"`.
#'
#' @return un vecteur de `n` codes couleur (HEX), du plus clair au plus foncé.
#' @family palettes IFE
#' @export
#'
#' @examples
#' ife_palette_seq()
#' ife_palette_seq(7)
#' ife_palette_seq(4, famille = "ambre")
ife_palette_seq <- function(n = 5, famille = c("petrole", "ambre")) {
  famille <- match.arg(famille)
  .ife_interpole(.ife$seq[[famille]], .ife_n(n, 5L))
}

#' Palette IFE divergente, autour de zéro (bêta)
#'
#' Rouge pour le négatif, pétrole pour le positif, gris au centre. Avec un
#' `n` impair, la couleur centrale est le gris neutre. Jusqu'à 7 couleurs, ce
#' sont exactement des couleurs du design system ; au-delà, elles sont
#' interpolées entre celles-ci. Écrire toujours le signe des valeurs.
#'
#' @param n nombre de couleurs (7 par défaut ; de préférence impair).
#'
#' @return un vecteur de `n` codes couleur (HEX), du négatif au positif.
#' @family palettes IFE
#' @export
#'
#' @examples
#' ife_palette_div()
#' ife_palette_div(5)
ife_palette_div <- function(n = 7) {
  .ife_interpole(.ife$div, .ife_n(n, 7L), centre = "#E3E2E4")
}

#' Couleurs IFE de mise en avant (bêta)
#'
#' Une série mise en avant (couleur vive, libellé en gras), les autres en
#' gris.
#'
#' @return un vecteur nommé : `serie`, `contexte`, `libelles`.
#' @family palettes IFE
#' @export
#'
#' @examples
#' f <- ife_palette_focus()
#' f["serie"]
#' \dontrun{
#' ggplot(data, aes(date, valeur, group = pays,
#'                  color = pays == "FRA")) +
#'   geom_line() +
#'   scale_color_manual(values = c(`TRUE` = f[["serie"]], `FALSE` = f[["contexte"]]),
#'                      guide = "none")
#' }
ife_palette_focus <- function() .ife$focus

#' Les 25 teintes du design system IFE (bêta)
#'
#' Six familles (pétrole, rouge, violet, vert, ambre, neutre) en quatre ou
#' cinq teintes, de 100 (clair) à 400 ou 500 (foncé). Les teintes 100 et 200
#' sont réservées aux aplats larges (barres, aires, cartes) ; les teintes 300
#' et plus aux courbes et marqueurs.
#'
#' @param famille une ou plusieurs familles ; toutes par défaut.
#' @param teinte une ou plusieurs teintes (`100` à `500`) ; toutes par défaut.
#'
#' @return un vecteur nommé de codes couleur (HEX), noms de la forme
#'   `"petrole-300"`.
#' @family palettes IFE
#' @export
#'
#' @examples
#' ife_teintes("petrole")
#' ife_teintes(teinte = 300)
#' ife_teintes("rouge", 400)
ife_teintes <- function(famille = names(.ife$teintes), teinte = NULL) {
  famille <- match.arg(famille, names(.ife$teintes), several.ok = TRUE)
  res <- unlist(lapply(famille, function(f) {
    x <- .ife$teintes[[f]]
    if (!is.null(teinte)) x <- x[names(x) %in% as.character(teinte)]
    stats::setNames(x, paste0(f, "-", names(x)))
  }))
  if (length(res) == 0) {
    cli::cli_abort("Aucune teinte {.val {teinte}} dans {.val {famille}}.")
  }
  res
}

#' Types de trait et formes de points IFE (facultatif)
#'
#' Pour qu'un graphique en courbes reste lisible en noir et blanc : un type de
#' trait et une forme de point par série, dans l'ordre de [ife_palette()]
#' avec `usage = "courbes"`. Les formes 21 à 25 se remplissent avec `fill`
#' (couleur de la série) et `colour = "white"`.
#'
#' @param n nombre de séries (6 au plus).
#'
#' @return `ife_linetypes()` : des noms de types de trait ; `ife_shapes()` :
#'   des codes de forme ggplot2.
#' @family palettes IFE
#' @export
#'
#' @examples
#' ife_linetypes(3)
#' ife_shapes(3)
ife_linetypes <- function(n = 6) {
  c("solid", "dashed", "dotted", "dotdash", "longdash", "twodash")[seq_len(min(.ife_n(n, 6L), 6L))]
}

#' @rdname ife_linetypes
#' @export
ife_shapes <- function(n = 6) {
  c(21, 22, 24, 23, 4, 3)[seq_len(min(.ife_n(n, 6L), 6L))]
}
