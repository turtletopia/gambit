# succeeds with a locally defined function

    Code
      test_function(x = "string")
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'array', not 'character'.

---

    Code
      test_function(x = list(1:5))
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'array', not 'list'.

---

    Code
      test_function(x = NULL)
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'array', not 'NULL'.

# `param` must be a string

    Code
      needs_array(param = TRUE, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'logical'.

---

    Code
      needs_array(param = 156L, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'integer'.

---

    Code
      needs_array(param = list("string"), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'list'.

---

    Code
      needs_array(param = c("string", "second"), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must have length 1.

---

    Code
      needs_array(param = character(0), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must have length 1.

---

    Code
      needs_array(param = NA_character_, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: May not be NA.

---

    Code
      needs_array(param = NULL, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'NULL'.

# `param` must be one of tested function parameters

    Code
      needs_array("y", identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be element of set {'x'}, but is 'y'.

# `any_missing` must be a flag

    Code
      needs_array(param = "x", expr = identity(x = 0L), any_missing = 156L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), any_missing = "TRUE")
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), any_missing = list(
          TRUE))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), any_missing = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), any_missing = logical(0))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), any_missing = NA)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: May not be NA.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), any_missing = NULL)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'NULL'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = 156L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = "TRUE")
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = list(TRUE))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = c(TRUE, FALSE))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = logical(0))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = NA)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: May not be NA.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "integerish", 
          any_missing = NULL)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'NULL'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = 156L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = "TRUE")
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = list(TRUE))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = c(TRUE, FALSE))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = logical(0))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = NA)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: May not be NA.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), mode = "list", 
          any_missing = NULL)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'any_missing' failed: Must be of type 'logical flag', not 'NULL'.

# `d` must be a positive count or NULL

    Code
      needs_array(param = "x", expr = identity(x = 0L), d = TRUE)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'd' failed: Must be of type 'count' (or 'NULL'), not 'logical'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), d = "156")
    Condition
      Error in `needs_array()`:
      ! Assertion on 'd' failed: Must be of type 'count' (or 'NULL'), not 'character'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), d = list(156L))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'd' failed: Must be of type 'count' (or 'NULL'), not 'list'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), d = 156.5)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'd' failed: Must be of type 'count' (or 'NULL'), not 'double'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), d = 156:157)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'd' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), d = integer(0))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'd' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), d = -4L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'd' failed: Must be >= 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), d = NA_integer_)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'd' failed: May not be NA.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), d = 0L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'd' failed: Must be >= 1.

# `d` can't be supplied with `min_d` or `max_d`

    Code
      needs_array("x", identity(x = 0L), d = 4L, min_d = 3L)
    Condition
      Error in `needs_array()`:
      ! Can't supply 'd' if 'min_d' or 'max_d' already supplied.

---

    Code
      needs_array("x", identity(x = 0L), d = 4L, max_d = 5L)
    Condition
      Error in `needs_array()`:
      ! Can't supply 'd' if 'min_d' or 'max_d' already supplied.

# `min_d` must be a positive count

    Code
      needs_array(param = "x", expr = identity(x = 0L), min_d = TRUE)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'min_d' failed: Must be of type 'count', not 'logical'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), min_d = "156")
    Condition
      Error in `needs_array()`:
      ! Assertion on 'min_d' failed: Must be of type 'count', not 'character'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), min_d = list(
          156L))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'min_d' failed: Must be of type 'count', not 'list'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), min_d = 156.5)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'min_d' failed: Must be of type 'count', not 'double'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), min_d = 156:157)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'min_d' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), min_d = integer(0))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'min_d' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), min_d = -4L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'min_d' failed: Must be >= 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), min_d = NA_integer_)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'min_d' failed: May not be NA.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), min_d = 0L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'min_d' failed: Must be >= 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), min_d = NULL)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'min_d' failed: Must be of type 'count', not 'NULL'.

# `max_d` must be a positive count

    Code
      needs_array(param = "x", expr = identity(x = 0L), max_d = TRUE)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Must be of type 'single integerish value', not 'logical'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), max_d = "156")
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Must be of type 'single integerish value', not 'character'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), max_d = list(
          156L))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Must be of type 'single integerish value', not 'list'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), max_d = 156.5)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Must be of type 'single integerish value', not 'double'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), max_d = 156:157)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), max_d = integer(0))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), max_d = -4L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Element 1 is not >= 2.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), max_d = NA_integer_)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: May not be NA.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), max_d = 0L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Element 1 is not >= 2.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), max_d = NULL)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Must be of type 'single integerish value', not 'NULL'.

# `max_d` must exceed `min_d`

    Code
      needs_array("x", identity(x = 0L), max_d = 1L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Element 1 is not >= 2.

---

    Code
      needs_array("x", identity(x = 0L), min_d = 5L, max_d = 3L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'max_d' failed: Element 1 is not >= 6.

# `null_ok` must be a flag

    Code
      needs_array(param = "x", expr = identity(x = 0L), null_ok = 156L)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), null_ok = "TRUE")
    Condition
      Error in `needs_array()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), null_ok = list(
          TRUE))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), null_ok = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'null_ok' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), null_ok = logical(0))
    Condition
      Error in `needs_array()`:
      ! Assertion on 'null_ok' failed: Must have length 1.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), null_ok = NA)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'null_ok' failed: May not be NA.

---

    Code
      needs_array(param = "x", expr = identity(x = 0L), null_ok = NULL)
    Condition
      Error in `needs_array()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'NULL'.

