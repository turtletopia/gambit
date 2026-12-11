# succeeds with a locally defined function

    Code
      test_function(x = "string")
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'matrix', not 'character'.

---

    Code
      test_function(x = list(1:5))
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'matrix', not 'list'.

---

    Code
      test_function(x = structure(1:5, dim = 5L))
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'matrix', not 'array'.

---

    Code
      test_function(x = NULL)
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'matrix', not 'NULL'.

# `param` must be a string

    Code
      needs_matrix(param = TRUE, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'logical'.

---

    Code
      needs_matrix(param = 156L, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'integer'.

---

    Code
      needs_matrix(param = list("string"), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'list'.

---

    Code
      needs_matrix(param = c("string", "second"), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must have length 1.

---

    Code
      needs_matrix(param = character(0), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must have length 1.

---

    Code
      needs_matrix(param = NA_character_, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: May not be NA.

---

    Code
      needs_matrix(param = NULL, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'NULL'.

# `param` must be one of tested function parameters

    Code
      needs_matrix("y", identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be element of set {'x'}, but is 'y'.

# `any_missing` must be a flag

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), any_missing = 156L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), any_missing = "TRUE")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), any_missing = list(
          TRUE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), any_missing = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), any_missing = logical(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), any_missing = NA)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), any_missing = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'NULL'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = 156L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = "TRUE")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = list(TRUE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = c(TRUE, FALSE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = logical(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = NA)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'NULL'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = 156L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = "TRUE")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = list(TRUE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = c(TRUE, FALSE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = logical(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = NA)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'NULL'.

# `all_missing` must be a flag

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), all_missing = 156L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), all_missing = "TRUE")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), all_missing = list(
          TRUE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), all_missing = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), all_missing = logical(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), all_missing = NA)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), all_missing = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'NULL'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          all_missing = 156L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          all_missing = "TRUE")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          all_missing = list(TRUE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          all_missing = c(TRUE, FALSE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          all_missing = logical(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          all_missing = NA)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "integerish", 
          all_missing = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'NULL'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          all_missing = 156L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          all_missing = "TRUE")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          all_missing = list(TRUE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          all_missing = c(TRUE, FALSE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          all_missing = logical(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          all_missing = NA)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), mode = "list", 
          all_missing = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'NULL'.

# `n_rows` must be a count or NULL

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_rows = TRUE)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_rows' failed: Must be of type 'count' (or 'NULL'), not 'logical'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_rows = "156")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_rows' failed: Must be of type 'count' (or 'NULL'), not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_rows = list(
          156L))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_rows' failed: Must be of type 'count' (or 'NULL'), not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_rows = 156.5)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_rows' failed: Must be of type 'count' (or 'NULL'), not 'double'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_rows = 156:157)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_rows' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_rows = integer(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_rows' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_rows = -4L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_rows' failed: Must be >= 0.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_rows = NA_integer_)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_rows' failed: May not be NA.

# `n_rows` can't be supplied with `min_rows` or `max_rows`

    Code
      needs_matrix("x", identity(x = 0L), n_rows = 4L, min_rows = 3L)
    Condition
      Error in `needs_matrix()`:
      ! Can't supply 'n_rows' if 'min_rows' or 'max_rows' already supplied.

---

    Code
      needs_matrix("x", identity(x = 0L), n_rows = 4L, max_rows = 5L)
    Condition
      Error in `needs_matrix()`:
      ! Can't supply 'n_rows' if 'min_rows' or 'max_rows' already supplied.

# `min_rows` must be a count

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_rows = TRUE)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_rows' failed: Must be of type 'count', not 'logical'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_rows = "156")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_rows' failed: Must be of type 'count', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_rows = list(
          156L))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_rows' failed: Must be of type 'count', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_rows = 156.5)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_rows' failed: Must be of type 'count', not 'double'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_rows = 156:157)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_rows' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_rows = integer(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_rows' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_rows = -4L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_rows' failed: Must be >= 0.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_rows = NA_integer_)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_rows' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_rows = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_rows' failed: Must be of type 'count', not 'NULL'.

# `max_rows` must be a count

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_rows = TRUE)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: Must be of type 'single integerish value', not 'logical'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_rows = "156")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: Must be of type 'single integerish value', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_rows = list(
          156L))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: Must be of type 'single integerish value', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_rows = 156.5)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: Must be of type 'single integerish value', not 'double'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_rows = 156:157)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_rows = integer(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_rows = -4L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: Element 1 is not >= 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_rows = NA_integer_)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_rows = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: Must be of type 'single integerish value', not 'NULL'.

# `max_rows` must exceed `min_rows`

    Code
      needs_matrix("x", identity(x = 0L), max_rows = 0L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: Element 1 is not >= 1.

---

    Code
      needs_matrix("x", identity(x = 0L), min_rows = 5L, max_rows = 3L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_rows' failed: Element 1 is not >= 6.

# `n_cols` must be a count or NULL

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_cols = TRUE)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_cols' failed: Must be of type 'count' (or 'NULL'), not 'logical'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_cols = "156")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_cols' failed: Must be of type 'count' (or 'NULL'), not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_cols = list(
          156L))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_cols' failed: Must be of type 'count' (or 'NULL'), not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_cols = 156.5)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_cols' failed: Must be of type 'count' (or 'NULL'), not 'double'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_cols = 156:157)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_cols' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_cols = integer(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_cols' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_cols = -4L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_cols' failed: Must be >= 0.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), n_cols = NA_integer_)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'n_cols' failed: May not be NA.

# `n_cols` can't be supplied with `min_cols` or `max_cols`

    Code
      needs_matrix("x", identity(x = 0L), n_cols = 4L, min_cols = 3L)
    Condition
      Error in `needs_matrix()`:
      ! Can't supply 'n_cols' if 'min_cols' or 'max_cols' already supplied.

---

    Code
      needs_matrix("x", identity(x = 0L), n_cols = 4L, max_cols = 5L)
    Condition
      Error in `needs_matrix()`:
      ! Can't supply 'n_cols' if 'min_cols' or 'max_cols' already supplied.

# `min_cols` must be a count

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_cols = TRUE)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_cols' failed: Must be of type 'count', not 'logical'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_cols = "156")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_cols' failed: Must be of type 'count', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_cols = list(
          156L))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_cols' failed: Must be of type 'count', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_cols = 156.5)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_cols' failed: Must be of type 'count', not 'double'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_cols = 156:157)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_cols' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_cols = integer(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_cols' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_cols = -4L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_cols' failed: Must be >= 0.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_cols = NA_integer_)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_cols' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), min_cols = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'min_cols' failed: Must be of type 'count', not 'NULL'.

# `max_cols` must be a count

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_cols = TRUE)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: Must be of type 'single integerish value', not 'logical'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_cols = "156")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: Must be of type 'single integerish value', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_cols = list(
          156L))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: Must be of type 'single integerish value', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_cols = 156.5)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: Must be of type 'single integerish value', not 'double'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_cols = 156:157)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_cols = integer(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_cols = -4L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: Element 1 is not >= 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_cols = NA_integer_)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), max_cols = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: Must be of type 'single integerish value', not 'NULL'.

# `max_cols` must exceed `min_cols`

    Code
      needs_matrix("x", identity(x = 0L), max_cols = 0L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: Element 1 is not >= 1.

---

    Code
      needs_matrix("x", identity(x = 0L), min_cols = 5L, max_cols = 3L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'max_cols' failed: Element 1 is not >= 6.

# `null_ok` must be a flag

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), null_ok = 156L)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), null_ok = "TRUE")
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), null_ok = list(
          TRUE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), null_ok = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'null_ok' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), null_ok = logical(0))
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'null_ok' failed: Must have length 1.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), null_ok = NA)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'null_ok' failed: May not be NA.

---

    Code
      needs_matrix(param = "x", expr = identity(x = 0L), null_ok = NULL)
    Condition
      Error in `needs_matrix()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'NULL'.

