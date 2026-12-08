#' Test a parameter that needs a single numeric value
#'
#' @description
#' Runs a series of expectations with incorrect parameter values expecting errors. The values are selected to cover
#' all different manners of incorrect input.
#'
#' @inherit fails_for details return
#'
#' @inheritParams needs_int
#' @param finite `logical(1)`\cr
#'  Whether to require the values to be finite.
#'
#' @seealso [checkmate::assert_number()] for \pkg{checkmate} counterpart.
#'
#' @export
needs_number <- function(param, expr, ..., na_ok = FALSE, lower = -Inf, upper = Inf, finite = FALSE, null_ok = FALSE) {
  ellipsis::check_dots_empty()

  checkmate::assert_flag(na_ok)
  checkmate::assert_number(lower)
  checkmate::assert_number(upper, lower = lower)
  checkmate::assert_flag(finite)
  checkmate::assert_flag(null_ok)

  failures <- list(
    TRUE,
    "156",
    list(156),
    c(156L, 157L),
    integer()
  )

  if (!na_ok) {
    failures <- append(failures, list(
      NA_integer_
    ))
  }

  if (lower > -Inf) {
    failures <- append(failures, list(
      -Inf,
      ceiling(lower) - 1
    ))
  }

  if (upper < Inf) {
    failures <- append(failures, list(
      Inf,
      floor(upper) + 1
    ))
  }

  if (finite) {
    failures <- append(failures, list(
      Inf,
      -Inf
    ))
  }

  if (!null_ok) {
    failures <- append(failures, list(
      NULL
    ))
  }

  rlang::inject(
    fails_for(param, !!rlang::enquo(expr), failures)
  )
}
