#' Test a parameter that needs a numeric vector
#'
#' @description
#' Runs a series of expectations with incorrect parameter values expecting errors. The values are selected to cover
#' all different manners of incorrect input.
#'
#' @inherit fails_for details return
#'
#' @inheritParams needs_integerish
#' @param finite `logical(1)`\cr
#'  Whether to require the values to be finite.
#'
#' @seealso [checkmate::assert_numeric()] for \pkg{checkmate} counterpart.
#'
#' @export
needs_numeric <- function(
  param, expr, ...,
  lower = -Inf, upper = Inf, finite = FALSE, any_missing = TRUE, all_missing = TRUE,
  len = NULL, min_len = 0L, max_len = Inf, unique = FALSE, sorted = FALSE,
  typed_missing = TRUE, null_ok = FALSE
) {
  ellipsis::check_dots_empty()

  checkmate::assert_number(lower)
  checkmate::assert_number(upper, lower = lower)
  checkmate::assert_flag(finite)
  checkmate::assert_flag(any_missing)
  checkmate::assert_flag(all_missing)
  assert_bounds(len, min_len, max_len)
  checkmate::assert_flag(unique)
  checkmate::assert_flag(sorted)
  checkmate::assert_flag(typed_missing)
  checkmate::assert_flag(null_ok)

  failures <- list(
    TRUE,
    "string",
    list(156L)
  )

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

  if (!any_missing) {
    failures <- append(failures, list(
      c(156L, NA_integer_)
    ))
  }

  if (!all_missing) {
    failures <- append(failures, list(
      c(NA_real_, NA_real_, NA_real_),
      numeric()
    ))
  }

  if (!is.null(len)) {
    failures <- append(failures, list(
      seq_len(len + 1)
    ))

    if (len > 0L) {
      failures <- append(failures, list(
        seq_len(len - 1)
      ))
    }
  }

  if (min_len > 0L) {
    failures <- append(failures, list(
      integer(),
      seq_len(min_len - 1)
    ))
  }

  if (max_len < Inf) {
    failures <- append(failures, list(
      seq_len(max_len + 1)
    ))
  }

  if (unique) {
    failures <- append(failures, list(
      c(1.7, 156, 1.7)
    ))
  }

  if (sorted) {
    failures <- append(failures, list(
      5:1
    ))
  }

  if (typed_missing) {
    failures <- append(failures, list(
      NA_character_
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
