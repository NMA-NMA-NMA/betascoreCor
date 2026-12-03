# Values of the application of the paper (table tbl-hept)

test_that("heptathlon data reproduce the paper", {
  skip_if_not_installed("HSAUR2")
  skip_on_cran()
  data("heptathlon", package = "HSAUR2", envir = environment())
  X <- as.matrix(heptathlon[, 1:7])
  run <- c("hurdles", "run200m", "run800m")
  X[, run] <- -X[, run]
  out <- which.min(heptathlon$score)
  st <- function(x, b) unname(bctest(x, "equi.unknown", beta = b, classical = FALSE)$statistic)
  expect_equal(st(X, 0), 82.40, tolerance = 1e-3)
  expect_equal(st(X[-out, ], 0), 47.51, tolerance = 1e-3)
  expect_equal(st(X, 0.1), 47.72, tolerance = 1e-3)
  expect_equal(st(X[-out, ], 0.1), 49.76, tolerance = 1e-3)
})
