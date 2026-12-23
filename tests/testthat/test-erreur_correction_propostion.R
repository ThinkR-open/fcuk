context("error_correction_propostion")

test_that("error_correction_propostion works", {
  expect_equal(error_correction_propostion("view")[1],"View")
  expect_equal(error_correction_propostion("sl")[1],"ls")
})

test_that("error_correction_propostion excludes asked_objet and duplicates", {
  expect_false("stats" %in% error_correction_propostion("stats"))

  objs <- get_all_objets_from_r()
  dups <- unique(objs[duplicated(objs)])
  cand <- dups[toupper(dups) != dups & !(toupper(dups) %in% objs)]
  skip_if(length(cand) == 0, "no suitable duplicated object in candidate pool")

  suggestions <- error_correction_propostion(toupper(cand[1]), n = 5)
  expect_equal(length(unique(suggestions)), 5)
})
