# Example call -----------------------------------------------------------------
test_that("succeeds with a locally defined function", {
  test_function <- function(x) {
    checkmate::assert_array(x)
  }

  needs_array(
    "x",
    test_function(x = 1:5)
  )
})

test_that("succeeds with an imported function", {
  skip("Yet to find an example")
})

# Defaults ---------------------------------------------------------------------
test_that("by default, tests non-arrays", {
  testthat::local_mocked_bindings(
    fails_for = function(expr, param, failures) { failures }
  )

  failures <- needs_array(
    "x",
    ignored()
  )

  expect_exists(failures, \(failure) {
    !checkmate::test_array(failure, null.ok = TRUE)
  })
})

# `param` ----------------------------------------------------------------------
test_arg_param(needs_array)

# `mode` -----------------------------------------------------------------------
test_arg_mode(needs_array, checkmate::test_array)

# `any_missing` ----------------------------------------------------------------
test_arg_any_missing(needs_array)
test_arg_any_missing(needs_array, mode = "integerish")
test_arg_any_missing(needs_array, mode = "list")

# `d` --------------------------------------------------------------------------
test_arg_d(needs_array, checkmate::test_array)

# `min_d` ----------------------------------------------------------------------
test_arg_min_d(needs_array, checkmate::test_array)

# `max_d` ----------------------------------------------------------------------
test_arg_max_d(needs_array, checkmate::test_array)

# `null_ok` --------------------------------------------------------------------
test_arg_null_ok(needs_array)
