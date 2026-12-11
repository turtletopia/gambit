# Example call -----------------------------------------------------------------
test_that("succeeds with a locally defined function", {
  test_function <- function(x) {
    checkmate::assert_matrix(x)
  }

  needs_matrix(
    "x",
    test_function(x = 1:5)
  )
})

test_that("succeeds with an imported function", {
  skip("Yet to find an example")
})

# Defaults ---------------------------------------------------------------------
test_that("by default, tests non-matrices", {
  testthat::local_mocked_bindings(
    fails_for = function(expr, param, failures) { failures }
  )

  failures <- needs_matrix(
    "x",
    ignored()
  )

  expect_exists(failures, \(failure) {
    !checkmate::test_matrix(failure, null.ok = TRUE)
  })
})

# `param` ----------------------------------------------------------------------
test_arg_param(needs_matrix)

# `mode` -----------------------------------------------------------------------
test_arg_mode(needs_matrix, checkmate::test_matrix)

# `any_missing` ----------------------------------------------------------------
test_arg_any_missing(needs_matrix)
test_arg_any_missing(needs_matrix, mode = "integerish")
test_arg_any_missing(needs_matrix, mode = "list")

# `all_missing` ----------------------------------------------------------------
test_arg_all_missing(needs_matrix, checkmate::test_matrix)
test_arg_all_missing(needs_matrix, checkmate::test_matrix, mode = "integerish")
test_arg_all_missing(needs_matrix, checkmate::test_matrix, mode = "list")

# `n_rows` --------------------------------------------------------------------------
test_arg_n_rows(needs_matrix, checkmate::test_matrix)

# `min_rows` ----------------------------------------------------------------------
test_arg_min_rows(needs_matrix, checkmate::test_matrix)

# `max_rows` ----------------------------------------------------------------------
test_arg_max_rows(needs_matrix, checkmate::test_matrix)

# `n_cols` --------------------------------------------------------------------------
test_arg_n_cols(needs_matrix, checkmate::test_matrix)

# `min_cols` ----------------------------------------------------------------------
test_arg_min_cols(needs_matrix, checkmate::test_matrix)

# `max_cols` ----------------------------------------------------------------------
test_arg_max_cols(needs_matrix, checkmate::test_matrix)

# `null_ok` --------------------------------------------------------------------
test_arg_null_ok(needs_matrix)
