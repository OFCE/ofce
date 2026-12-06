test_that("ife_palette renvoie les couleurs du design system dans l'ordre", {
  expect_equal(ife_palette(2), c("#21606E", "#E39A14"))
  expect_length(ife_palette(5), 5)
  expect_equal(ife_palette(3, usage = "courbes"), c("#1D7F8C", "#7D0000", "#A26800"))
  expect_equal(ife_palette(2, autres = TRUE), c("#21606E", "#E39A14", "#B4B1B8"))
})

test_that("ife_palette avertit au-delà du nombre de couleurs", {
  expect_warning(p <- ife_palette(7), "Autres")
  expect_length(p, 5)
  expect_error(ife_palette(0))
  expect_error(ife_palette(2.5))
})

test_that("seq et div donnent les ancres exactes ou une interpolation", {
  expect_equal(ife_palette_seq(), c("#96DCF8", "#44C0C7", "#1D7F8C", "#21606E", "#29242F"))
  expect_equal(ife_palette_seq(4, famille = "ambre"), c("#FDD7A6", "#E39A14", "#A26800", "#663900"))
  expect_length(ife_palette_seq(9), 9)
  expect_equal(ife_palette_seq(9)[c(1, 9)], c("#96DCF8", "#29242F"))
  expect_equal(ife_palette_div(), c("#7D0000", "#B42400", "#FFBBA9", "#E3E2E4", "#96DCF8", "#1D7F8C", "#21606E"))
  expect_equal(ife_palette_div(5), c("#7D0000", "#B42400", "#E3E2E4", "#1D7F8C", "#21606E"))
  expect_equal(ife_palette_div(3), c("#7D0000", "#E3E2E4", "#21606E"))
  expect_equal(ife_palette_div(9)[c(1, 5, 9)], c("#7D0000", "#E3E2E4", "#21606E"))
  expect_equal(ife_palette_seq(3), c("#96DCF8", "#1D7F8C", "#29242F"))
  expect_true(all(grepl("^#[0-9A-F]{6}$", ife_palette_div(11))))
})

test_that("teintes, focus, traits et formes", {
  expect_length(ife_teintes(), 25)
  expect_equal(ife_teintes("rouge", 400), c(`rouge-400` = "#7D0000"))
  expect_length(ife_teintes(teinte = 300), 6)
  expect_error(ife_teintes("rose"))
  expect_named(ife_palette_focus(), c("serie", "contexte", "libelles"))
  expect_equal(ife_palette_autres(), "#B4B1B8")
  expect_equal(ife_palette_ref(), "#29242F")
  expect_equal(ife_linetypes(2), c("solid", "dashed"))
  expect_length(ife_shapes(10), 6)
})
