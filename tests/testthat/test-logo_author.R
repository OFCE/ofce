logo_height <- function(...) {
  chunks <- licence_auteur(author = "Test", license = FALSE, ...)[[2]]$plot.tag@chunks[[1]]
  img_col <- intersect(c("img_data", "img_path"), names(chunks))[1]
  is_img <- !vapply(chunks[[img_col]], function(x) is.null(x) || all(is.na(x)), logical(1))
  chunks$height[is_img]
}

test_that("logo_scale modifie la hauteur du chunk image", {
  skip_if_not_installed("munch")

  h_small <- logo_height(logo_scale = 0.5)
  h_ref <- logo_height(logo_scale = 1)
  h_big <- logo_height(logo_scale = 2)

  expect_length(h_ref, 1)
  expect_equal(h_small, h_ref * 0.5)
  expect_equal(h_big, h_ref * 2)
})

image_chunks <- function(...) {
  chunks <- licence_auteur(author = "Test", ...)[[2]]$plot.tag@chunks[[1]]
  img_col <- intersect(c("img_data", "img_path"), names(chunks))[1]
  is_img <- !vapply(chunks[[img_col]], function(x) is.null(x) || all(is.na(x)), logical(1))
  chunks[is_img, c("width", "height")]
}

test_that("logo_scale conserve le rapport largeur/hauteur des images", {
  skip_if_not_installed("munch")

  ref <- image_chunks(logo_scale = 1)
  big <- image_chunks(logo_scale = 2)
  small <- image_chunks(logo_scale = 0.5)

  expect_equal(big$width / big$height, ref$width / ref$height)
  expect_equal(small$width / small$height, ref$width / ref$height)
  expect_equal(big$width, ref$width * 2)
})

test_that("logo_scale s'applique aussi à l'icône de licence", {
  skip_if_not_installed("munch")

  ref <- image_chunks(logo_scale = 1)
  big <- image_chunks(logo_scale = 2)

  expect_equal(nrow(ref), 2)
  expect_equal(big$height, ref$height * 2)
})

test_that("la hauteur du logo suit text_size", {
  skip_if_not_installed("munch")

  expect_equal(
    logo_height(text_size = 5, logo_scale = 1),
    logo_height(text_size = 2.5, logo_scale = 1) * 2
  )
})
