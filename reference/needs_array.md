# Test a parameter that needs an array

Runs a series of expectations with incorrect parameter values expecting
errors. The values are selected to cover all different manners of
incorrect input.

## Usage

``` r
needs_array(
  param,
  expr,
  ...,
  mode = NULL,
  any_missing = TRUE,
  d = NULL,
  min_d = 1L,
  max_d = Inf,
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

- d:

  `integer(1) | NULL`  
  Exact number of dimensions. If specified, can't specify `min_d` nor
  `max_d`.

- min_d:

  `integer(1)`  
  Minimum number of dimensions.

- max_d:

  `integer(1)`  
  Maximum number of dimensions. Must be more than `min_d`. If these were
  to be equal, set `d` instead.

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

[`checkmate::assert_array()`](https://mllg.github.io/checkmate/reference/checkArray.html)
for checkmate counterpart.
