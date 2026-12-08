# Example call -----------------------------------------------------------------
test_that("succeeds with a locally defined function", {
  test_function <- function(x) {
    checkmate::assert_number(x)
  }

  needs_number(
    "x",
    test_function(x = 0L)
  )
})

test_that("succeeds with an imported function", {
  skip("Yet to find an example")
})

# Defaults ---------------------------------------------------------------------
test_that("by default, tests 2+-length vector and 0-length vector", {
  testthat::local_mocked_bindings(
    fails_for = function(expr, param, failures) { failures }
  )

  failures <- needs_number(
    "x",
    ignored()
  )

  expect_exists(failures, \(failure) {
    checkmate::test_vector(failure, min.len = 2L)
  })
  expect_exists(failures, \(failure) {
    checkmate::test_vector(failure, len = 0L)
  })
})

test_that("by default, tests a scalar of mismatched type", {
  testthat::local_mocked_bindings(
    fails_for = function(expr, param, failures) { failures }
  )

  failures <- needs_number(
    "x",
    ignored()
  )

  expect_exists(failures, \(failure) {
    checkmate::test_scalar(failure) && !checkmate::test_number(failure)
  })
})

# `param` ----------------------------------------------------------------------
test_arg_param(needs_number)

# `na_ok` ----------------------------------------------------------------------
test_arg_na_ok(needs_number, NA_value = NA_real_)

# `lower` ----------------------------------------------------------------------
test_arg_lower(needs_number, checkmate::test_number)

# `upper` ----------------------------------------------------------------------
test_arg_upper(needs_number, checkmate::test_number)

# `finite` ---------------------------------------------------------------------
test_arg_finite(needs_number, checkmate::test_number)

# `null_ok` --------------------------------------------------------------------
test_arg_null_ok(needs_number)
