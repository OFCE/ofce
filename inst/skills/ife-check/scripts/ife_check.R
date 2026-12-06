#!/usr/bin/env Rscript
## ife_check.R — contrôles automatiques de conformité IFE/OFCE d'un projet Quarto.
##
## Usage : Rscript ife_check.R [dossier]        (défaut : dossier courant)
##         ou, dans R : source("ife_check.R"); ife_check("chemin/du/projet")
##
## Ne modifie rien. Affiche une liste de constats classés par gravité :
##   BLOQUANT  : à corriger avant toute publication
##   CORRIGER  : écart aux normes
##   VÉRIFIER  : à regarder par un humain (peut être légitime)
## Dépendances : base R ; {yaml} si disponible ; {ofce} pour la liste des mots-clés.

ife_check <- function(path = ".") {
  path <- normalizePath(path, mustWork = TRUE)
  out <- list()
  add <- function(niveau, fichier, ligne, message) {
    out[[length(out) + 1]] <<- data.frame(
      niveau = niveau, fichier = fichier, ligne = as.integer(ligne), message = message,
      stringsAsFactors = FALSE)
  }
  rel <- function(f) sub(paste0("^", path, "/?"), "", f)
  skip <- "(/_site/|/_freeze/|/\\.quarto/|/_extensions/|/renv/|/\\.git/|/node_modules/|/_template/)"

  qmds <- list.files(path, pattern = "\\.qmd$", recursive = TRUE, full.names = TRUE)
  qmds <- qmds[!grepl(skip, qmds) & !grepl("/_[^/]*$", qmds)]
  rs <- list.files(path, pattern = "\\.[rR]$", recursive = TRUE, full.names = TRUE)
  rs <- rs[!grepl(skip, rs)]

  ## ---- mots-clés autorisés ----
  kw <- NULL
  if (requireNamespace("ofce", quietly = TRUE)) {
    kw <- tryCatch(get("keywords", envir = asNamespace("ofce")), error = function(e) NULL)
    if (is.null(kw)) kw <- tryCatch({ e <- new.env(); utils::data("keywords", package = "ofce", envir = e); e$keywords },
                                    error = function(e) NULL)
  }

  read_yaml_header <- function(lines) {
    if (length(lines) < 2 || lines[1] != "---") return(NULL)
    end <- which(lines[-1] == "---")[1] + 1
    if (is.na(end)) return(NULL)
    txt <- paste(lines[2:(end - 1)], collapse = "\n")
    if (!requireNamespace("yaml", quietly = TRUE)) return(list(.raw = txt, .end = end))
    y <- tryCatch(yaml::yaml.load(txt), error = function(e) structure(list(), err = conditionMessage(e)))
    attr(y, "end") <- end
    y
  }

  quarto_yml <- file.path(path, "_quarto.yml")
  qy <- if (file.exists(quarto_yml) && requireNamespace("yaml", quietly = TRUE))
    tryCatch(yaml::read_yaml(quarto_yml), error = function(e) NULL) else NULL
  is_wp <- isTRUE(qy$ofce_wp) || isTRUE(qy$ofce_pb)

  ## ---- _quarto.yml ----
  if (!is.null(qy)) {
    yl <- readLines(quarto_yml, warn = FALSE)
    for (pat in c("^date:\\s*[\"']?(today|now|last-modified)", "^date-modified:\\s*last-modified"))
      for (i in grep(pat, yl)) add("CORRIGER", "_quarto.yml", i, "date non fixe (today / last-modified) : mettre une date AAAA-MM-JJ")
    for (i in grep("YYYY-MM-DD|Prénom Nom|Titre du (document|policy)", yl))
      add("BLOQUANT", "_quarto.yml", i, "valeur d'exemple du modèle non remplacée")
    if (!is.null(qy$csl)) add("CORRIGER", "_quarto.yml", NA, "csl: défini : le style est fixé par le format, le retirer")
  }

  bib_keys <- character()
  for (b in list.files(path, pattern = "\\.bib$", recursive = TRUE, full.names = TRUE)) {
    if (grepl(skip, b)) next
    bl <- readLines(b, warn = FALSE)
    bib_keys <- c(bib_keys, sub("^\\s*@\\w+\\s*\\{\\s*([^,]+),.*$", "\\1",
                               grep("^\\s*@\\w+\\s*\\{", bl, value = TRUE)))
    d <- bib_keys[duplicated(bib_keys)]
    for (k in unique(d)) add("BLOQUANT", rel(b), NA, paste0("clé BibTeX en double : ", k))
  }

  ## ---- chaque .qmd ----
  for (f in qmds) {
    L <- readLines(f, warn = FALSE, encoding = "UTF-8")
    rf <- rel(f)
    y <- read_yaml_header(L)
    end <- if (is.null(y)) 0 else attr(y, "end") %||% 0
    is_en <- grepl("\\.en\\.qmd$", f) || identical(y$lang, "en")
    is_eg <- isTRUE(y$ecograph)
    fmts <- if (is.list(y$format)) names(y$format) else as.character(y$format)
    titre_ok <- is_eg || any(grepl("gow|ecograph", fmts))   # formats où le titre est dans le graphique
    if (!is.null(attr(y, "err"))) add("BLOQUANT", rf, 1, paste("YAML illisible :", attr(y, "err")))

    ## YAML
    if (!is.null(y)) {
      if (!is.null(y$date) && grepl("^(today|now|last-modified)$", as.character(y$date)))
        add("CORRIGER", rf, grep("^date:", L)[1], "date: today/last-modified : mettre une date fixe AAAA-MM-JJ")
      if (!is.null(y[["date-modified"]]))
        add("CORRIGER", rf, grep("^date-modified:", L)[1], "date-modified à retirer (historique dans news.qmd)")
      ph <- grep("^[^#]*(Prénom Nom|First name Last name|mot-clé [0-9]|keyword [0-9]|https?:::|ref[0-9 ]*\"|Description (en moins|in less)|Titre de l'EcoGraph|EcoGraph title|20261231_XX)", L[seq_len(end)])
      for (i in ph) add("BLOQUANT", rf, i, "valeur d'exemple du modèle non remplacée")
      cats <- unlist(y$categories)
      if (length(cats) > 3) add("CORRIGER", rf, grep("^categories:", L)[1], "plus de 3 mots-clés")
      if (!is.null(kw) && length(cats)) {
        col <- if (is_en) "EN" else "FR"
        bad <- setdiff(cats, kw[[col]])
        if (is_eg) bad <- setdiff(bad, character())
        if (length(bad)) add("CORRIGER", rf, grep("^categories:", L)[1],
                             paste0("mot(s)-clé(s) hors ofce::keywords$", col, " : ", paste(bad, collapse = ", ")))
      }
      if ("EcoGraph" %in% cats && is_eg) add("CORRIGER", rf, grep("^categories:", L)[1], "ne pas mettre « EcoGraph » dans categories")
      if (!is.null(y$csl)) add("CORRIGER", rf, grep("^csl:", L)[1], "csl: défini : le style est fixé par le format")
      if (is_wp && basename(f) == "index.qmd" && !is.null(y$author))
        add("CORRIGER", rf, grep("^author:", L)[1], "auteurs dans index.qmd : ils vont dans _quarto.yml")
      if (is_wp && basename(f) == "index.qmd" && !is.null(y$title) && !is.null(qy$title) && !identical(y$title, qy$title))
        add("CORRIGER", rf, grep("^title:", L)[1], "titre différent de celui de _quarto.yml")
      if (is_eg) {
        if (!is.null(y$description) && nchar(y$description) > 295)
          add("BLOQUANT", rf, grep("^description:", L)[1], sprintf("description de %d caractères (max 295)", nchar(y$description)))
        if (!is.null(y$title) && nchar(y$title) > 90)
          add("VÉRIFIER", rf, grep("^title:", L)[1], sprintf("titre de %d caractères (~90 max sur le graphique)", nchar(y$title)))
        if (identical(y$freeze, FALSE)) add("BLOQUANT", rf, grep("^freeze:", L)[1], "freeze: false : la CI échouera (elle ne rend que depuis _freeze/)")
        else if (is.null(y$freeze)) add("VÉRIFIER", rf, NA, "freeze: true absent (présent dans le modèle)")
        dir_stem <- basename(dirname(f))
        if (!identical(sub("\\.(en\\.)?qmd$", "", basename(f)), dir_stem))
          add("CORRIGER", rf, NA, paste0("nom du fichier différent du nom du dossier (", dir_stem, ")"))
        if (!grepl("^[0-9]{8}_[A-Z]+_eg$", dir_stem))
          add("VÉRIFIER", rf, NA, "nom de dossier hors norme AAAAMMJJ_INITIALES_eg (initiales en majuscules)")
        if (is.null(y$nb) || identical(y$nb, 99L) || identical(y$nb, 99)) add("BLOQUANT", rf, grep("^nb:", L)[1], "numéro nb manquant ou d'exemple (99)")
        wd <- tryCatch(format(as.Date(as.character(y$date)), "%u"), error = function(e) NA)
        if (!is.null(y$date) && !is.na(wd) && wd != "1")
          add("VÉRIFIER", rf, grep("^date:", L)[1], "date de publication qui n'est pas un lundi")
        stem <- sub("\\.(en\\.)?qmd$", "", basename(f))
        if (!grepl(stem, paste(L[seq_len(end)], collapse = "\n"), fixed = TRUE))
          add("CORRIGER", rf, NA, "le nom du fichier n'apparaît pas dans output-file / permalink : copier depuis le modèle")
        if (is_en && !identical(y$image, "nofig-ecograph-en.png"))
          add("CORRIGER", rf, grep("^image:", L)[1], "version anglaise : image: nofig-ecograph-en.png")
        if (!is_en && !file.exists(sub("\\.qmd$", ".en.qmd", f)))
          add("VÉRIFIER", rf, NA, "pas de version anglaise (.en.qmd)")
      }
    }

    body <- if (end > 0) seq(end + 1, length(L)) else seq_along(L)
    g <- function(pat, niveau, msg, lines = body, fixed = FALSE, perl = TRUE) {
      hit <- lines[grepl(pat, L[lines], fixed = fixed, perl = if (fixed) FALSE else perl)]
      for (i in hit) add(niveau, rf, i, msg)
    }

    ## chunks
    g("^#\\|\\s*fig-(width|height)\\s*:", "CORRIGER", "fig-width/fig-height : utiliser fig-asp")
    g("\\b(rm\\(list\\s*=|setwd\\()", "CORRIGER", "rm(list=…)/setwd() dans le document")
    g("[\"'](?:[A-Za-z]:[/\\\\]|/Users/|/home/)", "CORRIGER", "chemin absolu : utiliser un chemin relatif")
    g("\\b(get_eurostat|get_insee_idbank|get_insee_dataset|get_idbank_list|rdb\\(|fredr\\(|download\\.file\\(|httr2?::|GET\\(|read_csv\\([\"']https?:|read\\.csv\\([\"']https?:|imfr::|OECD::get_dataset)",
      "CORRIGER", "téléchargement dans le .qmd : le mettre dans un script appelé par source_data()")
    g("coord_polar|geom_pie|pie\\(", "CORRIGER", "camembert : à remplacer par des barres (le dire à l'auteur, avec la raison)")
    g("sec_axis\\(|dup_axis\\(|sec\\.axis\\s*=", "CORRIGER", "double axe des ordonnées : deux panneaux ou base 100 (le dire à l'auteur)")
    g("windowsFonts|family\\s*=\\s*[\"'](?!Arimo)", "VÉRIFIER", "police codée en dur : laisser theme_ofce()")
    g("\\bggsave\\(", "VÉRIFIER", "ggsave() dans le document : inutile, girafy() gère les sorties")
    g("\\\\newpage|\\\\pagebreak|\\{\\{< pagebreak >\\}\\}", "VÉRIFIER", "saut de page forcé")
    if (is_en) {
      g("decimal\\.mark\\s*=\\s*[\"'],", "CORRIGER", "version anglaise : decimal.mark = \",\" codé en dur")
      g("\\b(fmt_val|fmt_pct|ofce_fmt_decimal|ofce_align_decimal)\\(", "CORRIGER", "version anglaise : ces fonctions écrivent à la française (virgule)")
      g("Réalisé par|Lecture :|Source :|Sources :|[Mm]illiards|Md€|\\bT[1-4] 20", "CORRIGER", "version anglaise : texte français restant")
    }
    if (is_eg) {
      g("^#\\|\\s*label:\\s*fig-", "CORRIGER", "EcoGraph : label nofig-…, pas fig-")
      g("theme_ofce\\(", "CORRIGER", "EcoGraph : ne pas rappeler theme_ofce(), utiliser theme()")
      g("cat\\(r\"\\(", "CORRIGER", "EcoGraph : texte d'analyse dans ::: analyse, pas cat()")
      if (!any(grepl("licence_auteur\\(", L))) add("CORRIGER", rf, NA, "EcoGraph : licence_auteur() absent")
      if (!any(grepl("fig-alt", L))) add("CORRIGER", rf, NA, "EcoGraph : texte alternatif (fig-alt) absent")
      lab <- if (is_en) "nofig-ecograph-en" else "nofig-ecograph"
      if (!any(grepl(paste0("label:\\s*", lab, "\\s*$"), L))) add("CORRIGER", rf, NA, paste0("EcoGraph : chunk ", lab, " absent (vignette)"))
    }

    ## graphiques sans caption : par chunk
    starts <- grep("^```\\{r", L); ends <- grep("^```\\s*$", L)
    for (s in starts) {
      e <- ends[ends > s][1]; if (is.na(e)) next
      ch <- L[s:e]
      if (any(grepl("ggplot\\(", ch)) && !any(grepl("ofce_caption\\(", ch)) && !any(grepl("^#\\|\\s*(eval|include):\\s*false", ch)))
        add("VÉRIFIER", rf, s, "chunk avec ggplot() sans ofce_caption() (source manquante ?)")
      if (!titre_ok && any(grepl("ggplot\\(", ch)) && any(grepl("\\btitle\\s*=", ch)) && any(grepl("labs\\(", ch)))
        add("VÉRIFIER", rf, s, "titre dans le graphique (labs(title=)) : le titre va dans fig-cap (sauf EcoGraph)")
    }

    ## texte
    txt_lines <- body[!grepl("^\\s*(#\\||##|```)", L[body])]
    g("\\((?:voir |cf\\.? )?(?:le |la )?(?:graphiques?|tableaux?|encadrés?|figures?) [0-9]", "CORRIGER",
      "renvoi en dur (« graphique 3 ») : utiliser @fig-/@tbl-/@tip-", lines = txt_lines)
    g("^\\*\\*(Graphique|Tableau|Figure|Encadré) [0-9.]+", "CORRIGER", "titre de figure/tableau en gras : en faire une légende", lines = txt_lines)
    g("!\\[\\]\\([^)]+\\)(?!\\{[^}]*#fig-)", "VÉRIFIER", "image sans légende ni label #fig- (hors div de figure)", lines = txt_lines)
    g("fig-alt=\"(Graphique|Figure) [0-9]", "CORRIGER", "fig-alt qui commence par « Graphique N » : décrire le contenu", lines = txt_lines)

    ## citations
    if (length(bib_keys)) {
      cites <- unique(unlist(regmatches(L[body], gregexpr("(?<![\\w.])@[A-Za-z][\\w:-]*", L[body], perl = TRUE))))
      cites <- sub("^@", "", cites)
      cites <- cites[!grepl("^(fig|tbl|sec|eq|tip|nte|wrn|imp|cau|lst|thm|lem)-", cites)]
      for (k in setdiff(cites, bib_keys)) {
        i <- grep(paste0("@", k, "\\b"), L)[1]
        if (!grepl("@[^ ]*\\.(com|fr|org|eu)", L[i])) add("CORRIGER", rf, i, paste0("citation @", k, " absente du .bib"))
      }
    }

    ## source_data sans cache
    sd <- regmatches(L, regexpr("(source_data|sourcoise)\\([\"'][^\"']+[\"']", L))
    for (s in unique(sd)) {
      script <- file.path(dirname(f), sub("^.*\\([\"']", "", sub("[\"']$", "", s)))
      cache <- file.path(dirname(script), ".sourcoise")
      if (file.exists(script) && !dir.exists(cache))
        add("VÉRIFIER", rf, NA, paste0("pas de cache .sourcoise/ à côté de ", rel(script), " (rendre puis committer le cache)"))
    }
  }

  ## ---- scripts R de données ----
  for (f in rs) {
    L <- readLines(f, warn = FALSE)
    if (any(grepl("get_idbank_list\\(", L)))
      add("CORRIGER", rel(f), grep("get_idbank_list\\(", L)[1], "get_idbank_list() dans un script de rendu : utiliser l'idbank direct")
    if (any(grepl("\\b(rm\\(list\\s*=|setwd\\()", L)))
      add("CORRIGER", rel(f), grep("\\b(rm\\(list\\s*=|setwd\\()", L)[1], "rm(list=…)/setwd() dans un script")
  }

  ## ---- fichiers lourds ----
  all <- list.files(path, recursive = TRUE, full.names = TRUE, all.files = TRUE)
  all <- all[!grepl("/\\.git/", all)]
  big <- all[file.size(all) > 90 * 1024^2]
  for (b in big) add("BLOQUANT", rel(b), NA, sprintf("fichier de %.0f Mo (> 90 Mo, refusé par GitHub) : .gitignore", file.size(b) / 1024^2))

  ## ---- sorties déjà rendues ----
  htmls <- list.files(path, pattern = "\\.html$", recursive = TRUE, full.names = TRUE)
  htmls <- htmls[!grepl("/(site_libs|_extensions|renv|\\.quarto)/", htmls)]
  for (h in htmls) {
    H <- readLines(h, warn = FALSE)
    n <- sum(grepl("\\?@(fig|tbl|sec|eq|tip)-", H))
    if (n) add("BLOQUANT", rel(h), NA, sprintf("%d renvoi(s) cassé(s) « ?@… » dans le HTML rendu", n))
    if (any(grepl("class=\"cell-output-error|^Error in |## Error", H)))
      add("BLOQUANT", rel(h), NA, "erreur R affichée dans le HTML rendu")
  }

  res <- if (length(out)) do.call(rbind, out) else
    data.frame(niveau = character(), fichier = character(), ligne = integer(), message = character())
  res <- unique(res)
  res <- res[order(match(res$niveau, c("BLOQUANT", "CORRIGER", "VÉRIFIER")), res$fichier, res$ligne), ]
  rownames(res) <- NULL
  res
}

`%||%` <- function(a, b) if (is.null(a)) b else a

print_ife_check <- function(res) {
  if (!nrow(res)) { cat("Aucun constat automatique. Reste la relecture humaine (voir le skill ife-check).\n"); return(invisible(res)) }
  for (n in c("BLOQUANT", "CORRIGER", "VÉRIFIER")) {
    r <- res[res$niveau == n, ]
    if (!nrow(r)) next
    cat(sprintf("\n== %s (%d)\n", n, nrow(r)))
    cat(sprintf("- %s%s : %s\n", r$fichier, ifelse(is.na(r$ligne), "", paste0(":", r$ligne)), r$message), sep = "")
  }
  invisible(res)
}

if (sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE)
  print_ife_check(ife_check(if (length(args)) args[1] else "."))
}
