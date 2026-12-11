# `param` ----------------------------------------------------------------------
test_arg_param <- function(needs_fn, ...) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("`param` must be a string", {
    rlang::inject(
      needs_string(
        "param",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })

  test_that("`param` must be one of tested function parameters", {
    rlang::inject(
      expect_snapshot(
        (!!needs_fn_sym)("y", identity(x = 0L), !!!dots),
        cran = TRUE,
        error = TRUE
      )
    )
  })
}

# `all_missing` ----------------------------------------------------------------
test_arg_all_missing <- function(needs_fn, test_fn, ...) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if not `all_missing` then tests a vector with no non-missing values", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    failures <- needs_fn(
      "x",
      ignored(),
      all_missing = FALSE,
      ...
    )

    # Covers vectors with only NA
    expect_exists(failures, \(failure) {
      test_fn(failure) && length(failure) > 0L && all(is.na(failure))
    })
    # Covers length-0 vectors
    expect_exists(failures, \(failure) {
      test_fn(failure) && length(failure) == 0L
    })

    failures_2 <- needs_fn(
      "x",
      ignored(),
      all_missing = TRUE,
      ...
    )

    expect_in(failures_2, failures)
  })

  test_that("`all_missing` must be a flag", {
    rlang::inject(
      needs_flag(
        "all_missing",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })
}

# `any_missing` ----------------------------------------------------------------
test_arg_any_missing <- function(needs_fn, ...) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if not `any_missing` then tests a vector with NA", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    failures <- needs_fn(
      "x",
      ignored(),
      any_missing = FALSE,
      ...
    )

    expect_exists(failures, \(failure) {
      anyNA(failure)
    })

    failures_2 <- needs_fn(
      "x",
      ignored(),
      any_missing = TRUE,
      ...
    )

    expect_in(failures_2, failures)
  })

  test_that("`any_missing` must be a flag", {
    rlang::inject(
      needs_flag(
        "any_missing",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })
}

# `d` --------------------------------------------------------------------------
test_arg_d <- factory_test_bound_exact(
  "d", "min_d", "max_d", "too few", "too many dimensions",
  chkm_min_arg = "min.d", chkm_max_arg = "max.d", positive = TRUE
)

# `finite` ---------------------------------------------------------------------
test_arg_finite <- function(needs_fn, test_fn, ...) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if `finite` then tests infinity", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    failures <- needs_fn(
      "x",
      ignored(),
      finite = TRUE,
      ...
    )

    expect_exists(failures, \(failure) {
      test_fn(failure) && !test_fn(failure, finite = TRUE)
    })

    failures_2 <- needs_fn(
      "x",
      ignored(),
      finite = FALSE,
      ...
    )

    expect_in(failures_2, failures)
  })

  test_that("`finite` must be a flag", {
    rlang::inject(
      needs_flag(
        "finite",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })
}

# `len` ------------------------------------------------------------------------
test_arg_len <- factory_test_bound_exact(
  "len", "min_len", "max_len", "a too short", "a too long vector",
  chkm_min_arg = "min.len", chkm_max_arg = "max.len"
)

# `lower` ---------------------------------------------------------------------
test_arg_lower <- function(needs_fn, test_fn, ...) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if `lower` above -Inf then tests a too low value", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    failures <- needs_fn(
      "x",
      ignored(),
      lower = 5L,
      ...
    )

    expect_exists(failures, \(failure) {
      test_fn(failure) && !test_fn(failure, lower = 5L)
    })

    failures_2 <- needs_fn(
      "x",
      ignored(),
      lower = -Inf,
      ...
    )

    expect_in(failures_2, failures)
  })

  test_that("`lower` must be a number", {
    rlang::inject(
      needs_number(
        "lower",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })
}

# `max_chars` ------------------------------------------------------------------
test_arg_max_chars <- factory_test_bound_upper("max_chars", "min_chars", "a too long string", chkm_arg = "max.chars")

# `max_cols` -------------------------------------------------------------------
test_arg_max_cols <- factory_test_bound_upper("max_cols", "min_cols", "too many columns", chkm_arg = "max.cols")

# `max_d` ----------------------------------------------------------------------
test_arg_max_d <- factory_test_bound_upper("max_d", "min_d", "too many dimensions", chkm_arg = "max.d", positive = TRUE)

# `max_len` --------------------------------------------------------------------
test_arg_max_len <- factory_test_bound_upper("max_len", "min_len", "a too long vector", chkm_arg = "max.len")

# `max_rows` -------------------------------------------------------------------
test_arg_max_rows <- factory_test_bound_upper("max_rows", "min_rows", "too many rows", chkm_arg = "max.rows")

# `min_chars` ------------------------------------------------------------------
test_arg_min_chars <- factory_test_bound_lower("min_chars", "a too short string", chkm_arg = "min.chars")

# `min_cols` -------------------------------------------------------------------
test_arg_min_cols <- factory_test_bound_lower("min_cols", "too few columns", chkm_arg = "min.cols")

# `min_d` ----------------------------------------------------------------------
test_arg_min_d <- factory_test_bound_lower("min_d", "too few dimensions", chkm_arg = "min.d", positive = TRUE)

# `min_len` --------------------------------------------------------------------
test_arg_min_len <- factory_test_bound_lower("min_len", "a too short vector", chkm_arg = "min.len")

# `min_rows` -------------------------------------------------------------------
test_arg_min_rows <- factory_test_bound_lower("min_rows", "too few rows", chkm_arg = "min.rows")

# `mode` -----------------------------------------------------------------------
test_arg_mode <- function(needs_fn, test_fn, ...) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if `mode` not NULL then tests object of mismatched mode", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    for (mode in c("logical", "integer", "integerish", "double", "numeric", "complex", "character", "list", "atomic")) {
      failures <- needs_fn(
        "x",
        ignored(),
        mode = mode,
        ...
      )

      expect_exists(failures, \(failure) {
        test_fn(failure) && !test_fn(failure, mode = mode)
      })

      failures_2 <- needs_fn(
        "x",
        ignored(),
        mode = NULL,
        ...
      )

      expect_in(failures_2, failures)
    }
  })

  test_that("`mode` must be one of allowed values", {
    skip("`needs_choice()` not implemented yet")
    rlang::inject(
      needs_choice(
        "n_chars",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots),
        choices = c("logical", "integer", "integerish", "double", "numeric", "complex", "character", "list", "atomic"),
        null_ok = TRUE
      )
    )
  })
}

# `n_chars` --------------------------------------------------------------------
test_arg_n_chars <- factory_test_bound_exact(
  "n_chars", "min_chars", "max_chars", "a too short", "a too long string",
  chkm_min_arg = "min.chars", chkm_max_arg = "max.chars"
)

# `n_cols` ---------------------------------------------------------------------
test_arg_n_cols <- factory_test_bound_exact(
  "n_cols", "min_cols", "max_cols", "too few", "too many columns",
  chkm_min_arg = "min.cols", chkm_max_arg = "max.cols"
)

# `n_rows` ---------------------------------------------------------------------
test_arg_n_rows <- factory_test_bound_exact(
  "n_rows", "min_rows", "max_rows", "too few", "too many rows",
  chkm_min_arg = "min.rows", chkm_max_arg = "max.rows"
)

# `na_ok` ----------------------------------------------------------------------
test_arg_na_ok <- function(needs_fn, ..., NA_value = NA) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if `na_ok` then doesn't test NA", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    failures <- needs_fn(
      "x",
      ignored(),
      na_ok = FALSE,
      ...
    )

    expect_contains(failures, list(NA_value))

    failures_2 <- needs_fn(
      "x",
      ignored(),
      na_ok = TRUE,
      ...
    )

    expect_disjoint(failures_2, list(NA_value))
    expect_in(failures_2, failures)
  })

  test_that("`na_ok` must be a flag", {
    rlang::inject(
      needs_flag(
        "na_ok",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })
}

# `null_ok` --------------------------------------------------------------------
test_arg_null_ok <- function(needs_fn, ...) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if `null_ok` then doesn't test NULL", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    failures <- needs_fn(
      "x",
      ignored(),
      null_ok = FALSE,
      ...
    )

    expect_contains(failures, list(NULL))

    failures_2 <- needs_fn(
      "x",
      ignored(),
      null_ok = TRUE,
      ...
    )

    expect_disjoint(failures_2, list(NULL))
    expect_in(failures_2, failures)
  })

  test_that("`null_ok` must be a flag", {
    rlang::inject(
      needs_flag(
        "null_ok",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })
}

# `sorted` ---------------------------------------------------------------------
test_arg_sorted <- function(needs_fn, test_fn, ...) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if `sorted` then tests a vector that's not sorted", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    failures <- needs_fn(
      "x",
      ignored(),
      sorted = TRUE,
      ...
    )

    expect_exists(failures, \(failure) {
      test_fn(failure, any.missing = FALSE, min.len = 2L) &&
        is.unsorted(failure)
    })

    failures_2 <- needs_fn(
      "x",
      ignored(),
      sorted = FALSE,
      ...
    )

    expect_in(failures_2, failures)
  })

  test_that("`sorted` must be a flag", {
    rlang::inject(
      needs_flag(
        "sorted",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })
}

# `typed_missing` --------------------------------------------------------------
test_arg_typed_missing <- function(needs_fn, ..., NA_value = NA_character_) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if `typed_missing` then tests `NA` of incorrect type", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    failures <- needs_fn(
      "x",
      ignored(),
      typed_missing = TRUE,
      ...
    )

    expect_contains(failures, list(NA_value))

    failures_2 <- needs_fn(
      "x",
      ignored(),
      typed_missing = FALSE,
      ...
    )

    expect_disjoint(failures_2, list(NA_value))
    expect_in(failures_2, failures)
  })

  test_that("`typed_missing` must be a flag", {
    rlang::inject(
      needs_flag(
        "typed_missing",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })
}

# `unique` ---------------------------------------------------------------------
test_arg_unique <- function(needs_fn, ...) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if `unique` then tests a vector with duplicates", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    failures <- needs_fn(
      "x",
      ignored(),
      unique = TRUE,
      ...
    )

    expect_exists(failures, \(failure) {
      any(duplicated(failure))
    })

    failures_2 <- needs_fn(
      "x",
      ignored(),
      unique = FALSE,
      ...
    )

    expect_in(failures_2, failures)
  })

  test_that("`unique` must be a flag", {
    rlang::inject(
      needs_flag(
        "unique",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })
}

# `upper` ---------------------------------------------------------------------
test_arg_upper <- function(needs_fn, test_fn, ...) {
  needs_fn_sym <- rlang::ensym(needs_fn)
  dots <- rlang::list2(...)

  test_that("if `upper` below Inf then tests a too high value", {
    testthat::local_mocked_bindings(
      fails_for = function(expr, param, failures) { failures }
    )

    failures <- needs_fn(
      "x",
      ignored(),
      upper = 5L,
      ...
    )

    expect_exists(failures, \(failure) {
      test_fn(failure) && !test_fn(failure, upper = 5L)
    })

    failures_2 <- needs_fn(
      "x",
      ignored(),
      upper = Inf,
      ...
    )

    expect_in(failures_2, failures)
  })

  test_that("`upper` must be a number", {
    rlang::inject(
      needs_number(
        "upper",
        (!!needs_fn_sym)("x", identity(x = 0L), !!!dots)
      )
    )
  })

  test_that("`upper` must not be less than `lower`", {
    rlang::inject(
      expect_snapshot(
        (!!needs_fn_sym)("x", identity(x = 0L), lower = 5L, upper = 3L, !!!dots),
        cran = TRUE,
        error = TRUE
      )
    )
  })
}
