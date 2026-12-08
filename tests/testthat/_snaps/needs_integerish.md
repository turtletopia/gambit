# succeeds with a locally defined function

    Code
      test_function(x = TRUE)
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'integerish', not 'logical'.

---

    Code
      test_function(x = "string")
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'integerish', not 'character'.

---

    Code
      test_function(x = list(156L))
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'integerish', not 'list'.

---

    Code
      test_function(x = c(156, 156.5))
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'integerish', but element 2 is not close to an integer.

---

    Code
      test_function(x = NA_character_)
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'integerish', not 'character'.

---

    Code
      test_function(x = NULL)
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'integerish', not 'NULL'.

# `param` must be a string

    Code
      needs_integerish(param = TRUE, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'logical'.

---

    Code
      needs_integerish(param = 156L, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'integer'.

---

    Code
      needs_integerish(param = list("string"), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'list'.

---

    Code
      needs_integerish(param = c("string", "second"), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must have length 1.

---

    Code
      needs_integerish(param = character(0), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must have length 1.

---

    Code
      needs_integerish(param = NA_character_, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: May not be NA.

---

    Code
      needs_integerish(param = NULL, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'NULL'.

# `param` must be one of tested function parameters

    Code
      needs_integerish("y", identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be element of set {'x'}, but is 'y'.

# `lower` must be a number

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), lower = TRUE)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'lower' failed: Must be of type 'number', not 'logical'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), lower = "156")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'lower' failed: Must be of type 'number', not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), lower = list(
          156))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'lower' failed: Must be of type 'number', not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), lower = 156:157)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'lower' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), lower = integer(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'lower' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), lower = NA_integer_)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'lower' failed: May not be NA.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), lower = NULL)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'lower' failed: Must be of type 'number', not 'NULL'.

# `upper` must be a number

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), upper = TRUE)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'upper' failed: Must be of type 'number', not 'logical'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), upper = "156")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'upper' failed: Must be of type 'number', not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), upper = list(
          156))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'upper' failed: Must be of type 'number', not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), upper = 156:157)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'upper' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), upper = integer(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'upper' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), upper = NA_integer_)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'upper' failed: May not be NA.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), upper = NULL)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'upper' failed: Must be of type 'number', not 'NULL'.

# `upper` must not be less than `lower`

    Code
      needs_integerish("x", identity(x = 0L), lower = 5L, upper = 3L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'upper' failed: Element 1 is not >= 5.

# `any_missing` must be a flag

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), any_missing = 156L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), any_missing = "TRUE")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), any_missing = list(
          TRUE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), any_missing = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), any_missing = logical(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), any_missing = NA)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'any_missing' failed: May not be NA.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), any_missing = NULL)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'NULL'.

# `all_missing` must be a flag

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), all_missing = 156L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), all_missing = "TRUE")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), all_missing = list(
          TRUE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), all_missing = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'all_missing' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), all_missing = logical(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'all_missing' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), all_missing = NA)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'all_missing' failed: May not be NA.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), all_missing = NULL)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'all_missing' failed: Must be of type 'logical flag', not 'NULL'.

# `len` must be a count or NULL

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), len = TRUE)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'len' failed: Must be of type 'count' (or 'NULL'), not 'logical'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), len = "156")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'len' failed: Must be of type 'count' (or 'NULL'), not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), len = list(
          156L))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'len' failed: Must be of type 'count' (or 'NULL'), not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), len = 156.5)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'len' failed: Must be of type 'count' (or 'NULL'), not 'double'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), len = 156:157)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'len' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), len = integer(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'len' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), len = -4L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'len' failed: Must be >= 0.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), len = NA_integer_)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'len' failed: May not be NA.

# `len` can't be supplied with `min_len` or `max_len`

    Code
      needs_integerish("x", identity(x = 0L), len = 4L, min_len = 3L)
    Condition
      Error in `needs_integerish()`:
      ! Can't supply 'len' if 'min_len' or 'max_len' already supplied.

---

    Code
      needs_integerish("x", identity(x = 0L), len = 4L, max_len = 5L)
    Condition
      Error in `needs_integerish()`:
      ! Can't supply 'len' if 'min_len' or 'max_len' already supplied.

# `min_len` must be a count

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), min_len = TRUE)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'min_len' failed: Must be of type 'count', not 'logical'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), min_len = "156")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'min_len' failed: Must be of type 'count', not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), min_len = list(
          156L))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'min_len' failed: Must be of type 'count', not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), min_len = 156.5)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'min_len' failed: Must be of type 'count', not 'double'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), min_len = 156:157)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'min_len' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), min_len = integer(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'min_len' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), min_len = -4L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'min_len' failed: Must be >= 0.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), min_len = NA_integer_)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'min_len' failed: May not be NA.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), min_len = NULL)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'min_len' failed: Must be of type 'count', not 'NULL'.

# `max_len` must be a count

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), max_len = TRUE)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: Must be of type 'single integerish value', not 'logical'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), max_len = "156")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: Must be of type 'single integerish value', not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), max_len = list(
          156L))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: Must be of type 'single integerish value', not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), max_len = 156.5)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: Must be of type 'single integerish value', not 'double'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), max_len = 156:157)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), max_len = integer(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), max_len = -4L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: Element 1 is not >= 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), max_len = NA_integer_)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: May not be NA.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), max_len = NULL)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: Must be of type 'single integerish value', not 'NULL'.

# `max_len` must exceed `min_len`

    Code
      needs_integerish("x", identity(x = 0L), max_len = 0L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: Element 1 is not >= 1.

---

    Code
      needs_integerish("x", identity(x = 0L), min_len = 5L, max_len = 3L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'max_len' failed: Element 1 is not >= 6.

# `unique` must be a flag

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), unique = 156L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'unique' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), unique = "TRUE")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'unique' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), unique = list(
          TRUE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'unique' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), unique = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'unique' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), unique = logical(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'unique' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), unique = NA)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'unique' failed: May not be NA.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), unique = NULL)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'unique' failed: Must be of type 'logical flag', not 'NULL'.

# `sorted` must be a flag

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), sorted = 156L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'sorted' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), sorted = "TRUE")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'sorted' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), sorted = list(
          TRUE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'sorted' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), sorted = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'sorted' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), sorted = logical(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'sorted' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), sorted = NA)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'sorted' failed: May not be NA.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), sorted = NULL)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'sorted' failed: Must be of type 'logical flag', not 'NULL'.

# `typed_missing` must be a flag

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), typed_missing = 156L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'typed_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), typed_missing = "TRUE")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'typed_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), typed_missing = list(
          TRUE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'typed_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), typed_missing = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'typed_missing' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), typed_missing = logical(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'typed_missing' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), typed_missing = NA)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'typed_missing' failed: May not be NA.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), typed_missing = NULL)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'typed_missing' failed: Must be of type 'logical flag', not 'NULL'.

# `null_ok` must be a flag

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), null_ok = 156L)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), null_ok = "TRUE")
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), null_ok = list(
          TRUE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), null_ok = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'null_ok' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), null_ok = logical(0))
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'null_ok' failed: Must have length 1.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), null_ok = NA)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'null_ok' failed: May not be NA.

---

    Code
      needs_integerish(param = "x", expr = identity(x = 0L), null_ok = NULL)
    Condition
      Error in `needs_integerish()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'NULL'.

