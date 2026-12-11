# Test a parameter that needs an array

Runs a series of expectations with incorrect parameter values expecting
errors. The values are selected to cover all different manners of
incorrect input.

## Usage

``` r
needs_matrix(
  param,
  expr,
  ...,
  mode = NULL,
  any_missing = TRUE,
  all_missing = TRUE,
  n_rows = NULL,
  min_rows = 0L,
  max_rows = Inf,
  n_cols = NULL,
  min_cols = 0L,
  max_cols = Inf,
  null_ok = FALSE
)
```

## Arguments

- param:

  `character(1)`  
  Name of the parameter to test.

- expr:

  `call(1)`  
  Example call to the tested function that does not fail.

- ...:

  Reserved for future extensions and must be empty.

- mode:

  `character(1) | NULL`  
  Storage mode of the array. Available values are `"logical"`,
  `"integer"`, `"integerish"`, `"double"`, `"numeric"`, `"complex"`,
  `"character"`, and `"list"`. Additionally, `"atomic"` tests for any
  mode other than `"list"`.

- any_missing:

  `logical(1)`  
  Whether missing values are allowed or not.

- all_missing:

  `logical(1)`  
  Whether matrices with no non-missing values are allowed or not.

- n_rows:

  `integer(1) | NULL`  
  Exact number of rows. If specified, can't specify `min_rows` nor
  `max_rows`.

- min_rows:

  `integer(1)`  
  Minimum number of rows.

- max_rows:

  `integer(1)`  
  Maximum number of rows. Must be more than `min_rows`. If these were to
  be equal, set `n_rows` instead.

- n_cols:

  `integer(1) | NULL`  
  Exact number of columns. If specified, can't specify `min_cols` nor
  `max_cols`.

- min_cols:

  `integer(1)`  
  Minimum number of columns.

- max_cols:

  `integer(1)`  
  Maximum number of columns. Must be more than `min_cols`. If these were
  to be equal, set `n_cols` instead.

- null_ok:

  `logical(1)`  
  Whether `NULL` is also allowed or not.

## Value

Nothing, called for its side effect of running expectations.

## Details

Uses
[`testthat::expect_snapshot()`](https://testthat.r-lib.org/reference/expect_snapshot.html)
under the hood.

## See also

[`checkmate::assert_matrix()`](https://mllg.github.io/checkmate/reference/checkMatrix.html)
for checkmate counterpart.
