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
#' @param all_missing `logical(1)`\cr
#'  Whether matrices with no non-missing values are allowed or not.
#' @param n_rows `integer(1) | NULL`\cr
#'  Exact number of rows. If specified, can't specify `min_rows` nor `max_rows`.
#' @param min_rows `integer(1)`\cr
#'  Minimum number of rows.
#' @param max_rows `integer(1)`\cr
#'  Maximum number of rows. Must be more than `min_rows`. If these were to be equal, set `n_rows` instead.
#' @param n_cols `integer(1) | NULL`\cr
#'  Exact number of columns. If specified, can't specify `min_cols` nor `max_cols`.
#' @param min_cols `integer(1)`\cr
#'  Minimum number of columns.
#' @param max_cols `integer(1)`\cr
#'  Maximum number of columns. Must be more than `min_cols`. If these were to be equal, set `n_cols` instead.
#'
#' @seealso [checkmate::assert_matrix()] for \pkg{checkmate} counterpart.
#'
#' @export
needs_matrix <- function(
  param, expr, ...,
  mode = NULL, any_missing = TRUE, all_missing = TRUE,
  n_rows = NULL, min_rows = 0L, max_rows = Inf, n_cols = NULL, min_cols = 0L, max_cols = Inf,
  null_ok = FALSE
) {
  # TODO: Implement parameters `row_names = NULL, col_names = NULL`
  ellipsis::check_dots_empty()

  checkmate::assert_choice(
    mode,
    choices = c("logical", "integer", "integerish", "double", "numeric", "complex", "character", "list", "atomic"),
    null.ok = TRUE
  )
  checkmate::assert_flag(any_missing)
  checkmate::assert_flag(all_missing)
  assert_bounds(n_rows, min_rows, max_rows)
  assert_bounds(n_cols, min_cols, max_cols)
  checkmate::assert_flag(null_ok)

  failures <- list(
    "string",
    list(1:5),
    array(1:5)
  )

  if (!is.null(mode)) {
    # Mismatching array type
    failures <- append(failures, list(
      switch(
        mode,
        logical = ,
        double = ,
        complex = matrix(1:4),
        integer = ,
        integerish = matrix(seq(3.5, 6.5)),
        character = ,
        list = ,
        numeric = matrix(c(TRUE, FALSE, FALSE)),
        atomic = matrix(list(1:5, 2))
      )
    ))
  }

  if (!any_missing) {
    failures <- append(failures, list(
      matrix(make_vector(mode, any_na = TRUE))
    ))
  }

  if (!all_missing) {
    failures <- append(failures, list(
      matrix(make_vector(mode, all_na = TRUE)),
      matrix(make_vector(mode, length = 0L))
    ))
  }

  if (!is.null(n_rows)) {
    failures <- append(failures, list(
      matrix(
        make_vector(mode, length = n_rows + 1L),
        nrow = n_rows + 1L
      )
    ))

    if (n_rows >= 1L) {
      failures <- append(failures, list(
        matrix(
          make_vector(mode, length = n_rows - 1L),
          nrow = n_rows - 1L
        )
      ))
    }
  }

  if (min_rows > 0L) {
    failures <- append(failures, list(
      matrix(
        make_vector(mode, length = min_rows - 1L),
        nrow = min_rows - 1L
      )
    ))
  }

  if (max_rows < Inf) {
    failures <- append(failures, list(
      matrix(
        make_vector(mode, length = max_rows + 1L),
        nrow = max_rows + 1L
      )
    ))
  }

  if (!is.null(n_cols)) {
    failures <- append(failures, list(
      matrix(
        make_vector(mode, length = n_cols + 1L),
        ncol = n_cols + 1L
      )
    ))

    if (n_cols >= 1L) {
      failures <- append(failures, list(
        matrix(
          make_vector(mode, length = n_cols - 1L),
          ncol = n_cols - 1L
        )
      ))
    }
  }

  if (min_cols > 0L) {
    failures <- append(failures, list(
      matrix(
        make_vector(mode, length = min_cols - 1L),
        ncol = min_cols - 1L
      )
    ))
  }

  if (max_cols < Inf) {
    failures <- append(failures, list(
      matrix(
        make_vector(mode, length = max_cols + 1L),
        ncol = max_cols + 1L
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
