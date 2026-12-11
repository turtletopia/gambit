factory_test_bound_exact <- function(
  arg, min_arg, max_arg, what_min, what_max,
  chkm_min_arg = min_arg, chkm_max_arg = max_arg, positive = FALSE
) {
  test_label_1 <- sprintf("if `%s` not NULL then tests %s and %s", arg, what_min, what_max)
  test_label_2 <- sprintf(
    "if `%s` is %i then tests %s only",
    arg,
    if (positive) 1L else 0L,
    what_max
  )
  test_label_3 <- sprintf(
    "`%s` must be a %scount or NULL",
    arg,
    if (positive) "positive " else ""
  )
  test_label_4 <- sprintf("`%s` can't be supplied with `%s` or `%s`", arg, min_arg, max_arg)

  args_1 <- rlang::list2("{arg}" := 4L, "{min_arg}" := 3L)
  args_2 <- rlang::list2("{arg}" := 4L, "{max_arg}" := 5L)

  function(needs_fn, test_fn, ...) {
    needs_fn_sym <- rlang::ensym(needs_fn)
    dots <- rlang::list2(...)

    test_that(test_label_1, {
      testthat::local_mocked_bindings(
        fails_for = function(expr, param, failures) { failures }
      )

      failures <- rlang::exec(
        needs_fn,
        "x",
        identity(x = 0),
        "{arg}" := 5L,
        ...
      )

      expect_exists(failures, \(failure) {
        test_fn(failure) && !rlang::exec(
          test_fn,
          failure,
          "{chkm_min_arg}" := 5L
        )
      })
      expect_exists(failures, \(failure) {
        test_fn(failure) && !rlang::exec(
          test_fn,
          failure,
          "{chkm_max_arg}" := 5L
        )
      })

      failures_2 <- rlang::exec(
        needs_fn,
        "x",
        identity(x = 0),
        "{arg}" := NULL,
        ...
      )

      expect_in(failures_2, failures)
    })

    test_that(test_label_2, {
      testthat::local_mocked_bindings(
        fails_for = function(expr, param, failures) { failures }
      )

      failures <- rlang::exec(
        needs_fn,
        "x",
        identity(x = 0),
        "{arg}" := if (positive) 1L else 0L,
        ...
      )

      expect_exists(failures, \(failure) {
        test_fn(failure) && !rlang::exec(
          test_fn,
          failure,
          "{chkm_max_arg}" := if (positive) 1L else 0L
        )
      })

      failures_2 <- rlang::exec(
        needs_fn,
        "x",
        identity(x = 0),
        "{arg}" := NULL,
        ...
      )

      expect_in(failures_2, failures)
    })

    test_that(test_label_3, {
      rlang::inject(
        needs_count(
          !!arg,
          (!!needs_fn_sym)("x", identity(x = 0L), !!!dots),
          positive = !!positive,
          null_ok = TRUE
        )
      )
    })

    test_that(test_label_4, {
      rlang::inject({
        expect_snapshot(
          (!!needs_fn_sym)("x", identity(x = 0L), !!!args_1, !!!dots),
          cran = TRUE,
          error = TRUE
        )
        expect_snapshot(
          (!!needs_fn_sym)("x", identity(x = 0L), !!!args_2, !!!dots),
          cran = TRUE,
          error = TRUE
        )
      })
    })
  }
}

factory_test_bound_lower <- function(arg, what, chkm_arg = arg, positive = FALSE) {
  test_label_1 <- sprintf(
    "if `%s` more than %i then tests %s",
    arg,
    if (positive) 1L else 0L,
    what
  )
  test_label_2 <- sprintf(
    "`%s` must be a %scount",
    arg,
    if (positive) "positive " else ""
  )

  function(needs_fn, test_fn, ...) {
    needs_fn_sym <- rlang::ensym(needs_fn)
    dots <- rlang::list2(...)

    test_that(test_label_1, {
      testthat::local_mocked_bindings(
        fails_for = function(expr, param, failures) { failures }
      )

      failures <- rlang::exec(
        needs_fn,
        "x",
        identity(x = 0),
        "{arg}" := 5L,
        ...
      )

      expect_exists(failures, \(failure) {
        test_fn(failure) && !rlang::exec(
          test_fn,
          failure,
          "{chkm_arg}" := 5L
        )
      })

      failures_2 <- rlang::exec(
        needs_fn,
        "x",
        identity(x = 0),
        "{arg}" := if (positive) 1L else 0L,
        ...
      )

      expect_in(failures_2, failures)
    })

    test_that(test_label_2, {
      rlang::inject(
        needs_count(
          !!arg,
          (!!needs_fn_sym)("x", identity(x = 0L), !!!dots),
          positive = !!positive
        )
      )
    })
  }
}

factory_test_bound_upper <- function(arg, min_arg, what, chkm_arg = arg, positive = FALSE) {
  test_label_1 <- sprintf("if `%s` less than Inf then tests %s", arg, what)
  test_label_2 <- sprintf(
    "`%s` must be a %scount",
    arg,
    if (positive) "positive " else ""
  )
  test_label_3 <- sprintf("`%s` must exceed `%s`", arg, min_arg)

  args_1 <- rlang::list2("{arg}" := if (positive) 1L else 0L)
  args_2 <- rlang::list2("{min_arg}" := 5L, "{arg}" := 3L)

  function(needs_fn, test_fn, ...) {
    needs_fn_sym <- rlang::ensym(needs_fn)
    dots <- rlang::list2(...)

    test_that(test_label_1, {
      testthat::local_mocked_bindings(
        fails_for = function(expr, param, failures) { failures }
      )

      failures <- rlang::exec(
        needs_fn,
        "x",
        identity(x = 0),
        "{arg}" := 5L,
        ...
      )

      expect_exists(failures, \(failure) {
        test_fn(failure) && !rlang::exec(
          test_fn,
          failure,
          "{chkm_arg}" := 5L
        )
      })

      failures_2 <- rlang::exec(
        needs_fn,
        "x",
        identity(x = 0),
        "{arg}" := Inf,
        ...
      )

      expect_in(failures_2, failures)
    })

    test_that(test_label_2, {
      rlang::inject(
        needs_count(
          !!arg,
          (!!needs_fn_sym)("x", identity(x = 0L), !!!dots),
          positive = !!positive
        )
      )
    })

    test_that(test_label_3, {
      rlang::inject({
        expect_snapshot(
          (!!needs_fn_sym)("x", identity(x = 0L), !!!args_1, !!!dots),
          cran = TRUE,
          error = TRUE
        )
        expect_snapshot(
          (!!needs_fn_sym)("x", identity(x = 0L), !!!args_2, !!!dots),
          cran = TRUE,
          error = TRUE
        )
      })
    })
  }
}
