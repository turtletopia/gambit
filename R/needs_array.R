#' Test a parameter that needs an array
#'
#' @description
#' Runs a series of expectations with incorrect parameter values expecting errors. The values are selected to cover
#' all different manners of incorrect input.
#'
#' @inherit fails_for details return
#'
#' @inheritParams needs_scalar
#' @param mode `character(1) | NULL`\cr
#'  Storage mode of the array. Available values are `"logical"`, `"integer"`, `"integerish"`, `"double"`, `"numeric"`,
#'  `"complex"`, `"character"`, and `"list"`. Additionally, `"atomic"` tests for any mode other than `"list"`.
#' @param any_missing `logical(1)`\cr
#'  Whether missing values are allowed or not.
#' @param d `integer(1) | NULL`\cr
#'  Exact number of dimensions. If specified, can't specify `min_d` nor `max_d`.
#' @param min_d `integer(1)`\cr
#'  Minimum number of dimensions.
#' @param max_d `integer(1)`\cr
#'  Maximum number of dimensions. Must be more than `min_d`. If these were to be equal, set `d` instead.
#'
#' @seealso [checkmate::assert_array()] for \pkg{checkmate} counterpart.
#'
#' @export
needs_array <- function(
  param, expr, ...,
  mode = NULL, any_missing = TRUE, d = NULL, min_d = 1L, max_d = Inf,
  null_ok = FALSE
) {
  ellipsis::check_dots_empty()

  checkmate::assert_choice(
    mode,
    choices = c("logical", "integer", "integerish", "double", "numeric", "complex", "character", "list", "atomic"),
    null.ok = TRUE
  )
  checkmate::assert_flag(any_missing)
  assert_bounds(d, min_d, max_d, positive = TRUE)
  checkmate::assert_flag(null_ok)

  failures <- list(
    "string",
    list(1:5)
  )

  if (!is.null(mode)) {
    # Mismatching array type
    failures <- append(failures, list(
      switch(
        mode,
        logical = ,
        double = ,
        complex = array(1:4),
        integer = ,
        integerish = array(seq(3.5, 6.5)),
        character = ,
        list = ,
        numeric = array(c(TRUE, FALSE, FALSE)),
        atomic = array(list(1:5, 2))
      )
    ))
  }

  if (!any_missing) {
    failures <- append(failures, list(
      array(make_vector(mode, any_na = TRUE))
    ))
  }

  if (!is.null(d)) {
    failures <- append(failures, list(
      array(
        make_vector(mode),
        dim = c(4L, rep(1L, times = d))
      )
    ))

    if (d >= 2L) {
      failures <- append(failures, list(
        array(
          make_vector(mode),
          dim = c(4L, rep(1L, times = d - 2L))
        )
      ))
    }
  }

  if (min_d > 1L) {
    failures <- append(failures, list(
      array(
        make_vector(mode),
        dim = c(4L, rep(1L, times = min_d - 2L))
      )
    ))
  }

  if (max_d < Inf) {
    failures <- append(failures, list(
      array(
        make_vector(mode),
        dim = c(4L, rep(1L, times = max_d))
      )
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
