# Example call -----------------------------------------------------------------
test_that("succeeds with a locally defined function", {
  test_function <- function(x) {
    checkmate::assert_numeric(x, typed.missing = TRUE)
  }

  needs_numeric(
    "x",
    test_function(x = 1:5)
  )
})

test_that("succeeds with an imported function", {
  skip("Yet to find an example")
})

# `param` ----------------------------------------------------------------------
test_arg_param(needs_numeric)

# `lower` ---------------------------------------------------------------------
test_arg_lower(needs_numeric, \(...) {
  checkmate::test_numeric(..., all.missing = FALSE)
})

# `upper` ----------------------------------------------------------------------
test_arg_upper(needs_numeric, \(...) {
  checkmate::test_numeric(..., all.missing = FALSE)
})

# `finite` ---------------------------------------------------------------------
test_arg_finite(needs_numeric, checkmate::test_numeric)

# `any_missing` ----------------------------------------------------------------
test_arg_any_missing(needs_numeric)

# `all_missing` ----------------------------------------------------------------
test_arg_all_missing(needs_numeric, checkmate::test_numeric)

# `len` ------------------------------------------------------------------------
test_arg_len(needs_numeric, checkmate::test_numeric)

# `min_len` --------------------------------------------------------------------
test_arg_min_len(needs_numeric, checkmate::test_numeric)

# `max_len` --------------------------------------------------------------------
test_arg_max_len(needs_numeric, checkmate::test_numeric)

# `unique` ---------------------------------------------------------------------
test_arg_unique(needs_numeric)

# `sorted` ---------------------------------------------------------------------
test_arg_sorted(needs_numeric, checkmate::test_numeric)

# `typed_missing` --------------------------------------------------------------
test_arg_typed_missing(needs_numeric)

# `null_ok` --------------------------------------------------------------------
test_arg_null_ok(needs_numeric)
