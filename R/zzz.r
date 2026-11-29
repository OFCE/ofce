.onLoad <- function (libname, pkgname) {
  op <- options()
  op.ofce <- list(
    ofce.background_color = "transparent",
    ofce.base_family = "Arimo",
    ofce.title_family = "Merriweather",
    ofce.marquee = TRUE,
    ofce.base_size = 12,
    sourcoise.force_exec = FALSE,
    sourcoise.prevent_exec = FALSE,
    sourcoise.cache_rep = ".data",
    sourcoise.hash = TRUE,
    sourcoise.metadata = FALSE,
    sourcoise.lapse = "never",
    sourcoise.src_in = "project",
    sourcoise.wd = "file",
    sourcoise.unfreeze = FALSE,
    sourcoise.unfreeze = FALSE,
    sourcoise.init_fn = init_qmd,
    ofce.caption.ofce = TRUE,
    ofce.caption.srcplus = NULL,
    ofce.caption.wrap = 100,
    ofce.caption.author = FALSE,
    ofce.caption.marquee_translate = FALSE,
    ofce.caption.glue = TRUE,
    ofce.caption.lang = "fr",
    ofce.init_qmd.local = FALSE,
    ofce.tabsetize.pdf = "all",
    ofce.savegraph = FALSE,
    ofce.savegraph.dir = "_sav_graph",
    ofce.output_extension = ".csv",
    ofce.output_prefix = "ofce-",
    ofce.tab.font.size = 12,
    # pile de polices des tableaux : que des polices reelles, les familles
    # generiques CSS ("sans-serif", "system-ui") ne sont pas comprises par typst
    ofce.tab.font.names = c("Open Sans", "Helvetica", "Arial"),
    ofce.tab.fill = "#FFEDED",
    ofce.licence.tag_position = c(0.98, 0.99),
    ofce.licence.year = 2026,
    ofce.licence.text_size = 2.5,
    ofce.licence.logo_scale = 0.9)

  toset <- !(names(op.ofce) %in% names(op))
  if (any(toset)) options(op.ofce[toset])
  library(marquee)
  fonts_dir <- system.file("fonts", package= "ofce")

  sysfonts::font_add(
    "Arimo",
    regular  = stringr::str_c(fonts_dir, "/Arimo/Arimo-Regular.ttf"),
    italic = stringr::str_c(fonts_dir, "/Arimo/Arimo-Italic.ttf"),
    bold = stringr::str_c(fonts_dir, "/Arimo/Arimo-Bold.ttf"),
    bolditalic = stringr::str_c(fonts_dir, "/Arimo/Arimo-BoldItalic.ttf")
  )
  sysfonts::font_add(
    "Merriweather",
    regular  = stringr::str_c(fonts_dir, "/Merriweather/Merriweather-Regular.ttf"),
    italic = stringr::str_c(fonts_dir, "/Merriweather/Merriweather-Italic.ttf"),
    bold = stringr::str_c(fonts_dir, "/Merriweather/Merriweather-Bold.ttf"),
    bolditalic = stringr::str_c(fonts_dir, "/Merriweather/Merriweather-BoldItalic.ttf")
  )
  sysfonts::font_add(
    "Open Sans",
    regular  = stringr::str_c(fonts_dir, "/OpenSans/OpenSans-Regular.ttf"),
    italic = stringr::str_c(fonts_dir, "/OpenSans/OpenSans-Italic.ttf"),
    bold = stringr::str_c(fonts_dir, "/OpenSans/OpenSans-Bold.ttf"),
    bolditalic = stringr::str_c(fonts_dir, "/OpenSans/OpenSans-BoldItalic.ttf")
  )
  # sysfonts::font_add(
  #   "Nunito",
  #   regular  = stringr::str_c(fonts_dir, "/Nunito/Nunito-Regular.ttf"),
  #   italic = stringr::str_c(fonts_dir, "/Nunito/Nunito-Italic.ttf"),
  #   bold = stringr::str_c(fonts_dir, "/Nunito/Nunito-Bold.ttf"),
  #   bolditalic = stringr::str_c(fonts_dir, "/Nunito/Nunito-BoldItalic.ttf"))
  #
  # sysfonts::font_add(
  #   "Roboto",
  #   regular  = stringr::str_c(fonts_dir, "/Roboto/Roboto-Regular.ttf"),
  #   italic = stringr::str_c(fonts_dir, "/Roboto/Roboto-Italic.ttf"),
  #   bold = stringr::str_c(fonts_dir, "/Roboto/Roboto-Bold.ttf"),
  #   bolditalic = stringr::str_c(fonts_dir, "/Roboto/Roboto-BoldItalic.ttf"))

}
