## rinit.r est exécuté par init_qmd(), normalement en début de qmd.
## On peut ajouter toute fonction ou toute option que l'on souhaite propager sur l'ensemble de son projet.

library(knitr)
opts_chunk$set(
  fig.pos="htb",
  out.extra="",
  dev="svglite",
  dev.args = list(bg = "transparent"),
  out.width="100%",
  fig.showtext=TRUE,
  message = qmd_message,
  warning = qmd_warning,
  echo = qmd_echo,
  error = TRUE)

library(tidyverse)
library(glue)
library(ggiraph)
library(ofce)
library(yaml)
library(gt)
library(marquee)
library(readxl)

scale_font_typst <- ifelse(exists("scale_font_typst"), scale_font_typst,1)  # argument à laisser à 1, sauf si format particulier, modifier dans le qmd directement
scale_font_html <- ifelse(exists("scale_font_html"), scale_font_html,1)  # argument à laisser à 1, sauf si format particulier, modifier dans le qmd directement

options(
  # OutDec = ",",
  ofce.base_size = 9 * scale_font_html,
  ofce.background_color = "transparent",
  ofce.source_data.src_in = "project",
  ofce.caption.ofce = FALSE,
  ofce.marquee = TRUE, # marquee par défaut ; "munch" possible (compatible ggiraph)
  ofce.base_family = "Arimo",
  ofce.caption.srcplus = NULL,
  ofce.caption.wrap = 0,
  sourcoise.init_fn = ofce::init_qmd,
  sourcoise.grow_cache = Inf,
  ofce.output_extension = "xlsx",
  ofce.savegrah = FALSE,
  ofce.output_prefix = "ofce-",
  ofce.licence.logo_scale = 0.8,
  ofce.licence.text_size = 2,
  ofce.licence.tag_position = c(1, 1))

showtext::showtext_opts(dpi = 120)
showtext::showtext_auto()

tooltip_css  <-
  "font-family:Arimo;
  background-color:snow;
  border-radius:5px;
  border-color:gray;
  border-style:solid;
  border-width:0.5px;
  font-size:9pt;
  padding:4px;
  box-shadow: 2px 2px 2px gray;
  r:20px;"

## Le moteur de texte (marquee, munch ou texte simple) est choisi par
## options(ofce.marquee = TRUE / "munch" / FALSE). Pour rester valable quel que
## soit le moteur, on ne remplace pas les elements construits par theme_ofce()
## (ce qui changerait leur classe et perdrait style, lineheight 0.9 de la
## caption, etc.) : on en modifie seulement les champs voulus.
theme_gow <- theme_ofce(
  plot.title.position = "plot",
  plot.margin = margin(l = 12, r = 12))
theme_gow$plot.title$lineheight <- 0.85
theme_gow$plot.title$margin     <- margin(b = 5)
theme_gow$plot.subtitle$margin  <- margin(t = 0, r = 0, b = 7, l = 0)
theme_gow$plot.caption$margin   <- margin(t = 10, b = 2)
## caption en taille fixe (6,5 pt), mise à l'échelle pour typst
theme_gow$plot.caption$size     <- 6.5 * if (knitr::is_html_output()) 1 else scale_font_typst

ggplot2::set_theme(theme_gow)

## Les geoms texte (geom_text, geom_label...) lisent leur police dans l'element
## `geom` du theme, que theme_ofce() ne renseigne pas : sans cela ils tombent sur
## la police par defaut du device au lieu d'Arimo.
ggplot2::update_theme(geom = ggplot2::element_geom(family = getOption("ofce.base_family")))


if(knitr::is_html_output())
  ggplot2::update_theme(text = element_text(size = 9 * scale_font_html)
                        ) else
    ggplot2::update_theme(
      text = element_text(size = 9 * scale_font_typst),
      plot.title = element_blank(),
      plot.subtitle = element_blank()
    )

if(.Platform$OS.type=="windows")
  Sys.setlocale(locale = "fr_FR.utf8") else
    Sys.setlocale(locale = "fr_FR")

ccsummer <- function(n=4) PrettyCols::prettycols("Summer", n=n)
ccjoy <- function(n=4) PrettyCols::prettycols("Joyful", n=n)

bluish <- ccjoy()[1]
redish <- ccjoy()[2]
yelish <- ccsummer()[2]
greenish <- ccsummer()[4]
darkgreenish <- ccsummer()[3]
darkbluish <- ccjoy()[4]

pays_long <- c(FRA = "France", EUZ = "Zone euro", DEU = "Allemagne", ESP = "Espagne", GBR = "Royaume-Uni", USA = "Etats-Unis d'Amérique",
               BRA = "Brésil", CHI = "Chine", PECO = "Pays d'Europe centrale et orientale", NLD = "Pays-Bas", CHE = "Suisse",
               NOR = "Norvège", GRC = "Grèce", SWE  = "Suède", ITA = "Italie", AUT = "Autriche", FIN = "Finlande", AUS = "Australie",
               BEL  = "Belgique", DEN = "Danemark", PRT = "Portugal", CAN ="Canada", MEX = "Mexique", IND = "Inde", JPN= "Japon")

conflicted::conflict_prefer_all("dplyr", quiet = TRUE)
conflicted::conflicts_prefer(lubridate::year, .quiet = TRUE)
conflicted::conflicts_prefer(lubridate::month, .quiet = TRUE)
conflicted::conflicts_prefer(lubridate::quarter, .quiet = TRUE)

####
options(ofce.output_prefix = "g_")
titre <- rmarkdown::metadata$title
auteur <- rmarkdown::metadata$author[[1]]$name

if(!knitr::is_html_output())
  opts_chunk$set(out.width = "95%")
