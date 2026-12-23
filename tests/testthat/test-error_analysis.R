context("error_analysis")

test_that("fcuk::error_analysis works", {
  expect_match(error_analysis("iri"),"iris")
  # expect_match(error_analysis("dplir"),"dplyr")
})

test_that("error_analysis does not suggest missing object when include.only is used", {
  skip_if_not_installed("boot")
  skip_if("package:boot" %in% search(), "boot package is already attached")
  library(boot, include.only = "boot.ci")
  on.exit(detach("package:boot", unload = FALSE), add = TRUE)

  capture.output(direct_res <- error_analysis("boot"))
  expect_false("boot" %in% strsplit(direct_res, gettext(" or "), fixed = TRUE)[[1]])

  try(boot, silent = TRUE)
  skip_if(length(catch_error()) == 0, "error message format not recognized in current locale")
  capture.output(caught_res <- error_analysis())
  expect_false("boot" %in% strsplit(caught_res, gettext(" or "), fixed = TRUE)[[1]])
})
