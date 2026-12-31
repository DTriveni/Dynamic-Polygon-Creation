# Run from the repository root with:  Rscript tests/test_app.R
library(testthat)
suppressPackageStartupMessages(source("app.R"))

test_that("a polygon has one corner per side, all on the circle", {
  for (sides in 3:20) {
    corners <- polygon_vertices(radius = 2, sides = sides)
    expect_equal(nrow(corners), sides)
    expect_equal(sqrt(corners$x^2 + corners$y^2), rep(2, sides))
  }
})

test_that("all sides have the same length", {
  corners <- polygon_vertices(radius = 3, sides = 7)
  following <- corners[c(2:7, 1), ]
  lengths <- sqrt((corners$x - following$x)^2 + (corners$y - following$y)^2)
  expect_equal(lengths, rep(2 * 3 * sin(pi / 7), 7))
})

test_that("shapes with fewer than three sides are rejected", {
  expect_error(polygon_vertices(radius = 2, sides = 2))
})

test_that("the app draws when the sliders change", {
  shiny::testServer(server, {
    session$setInputs(radius = 4, sides = 6)
    expect_match(output$polygon$src, "^data:image/png")
  })
})
