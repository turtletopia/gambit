# succeeds with a locally defined function

    Code
      test_function(x = TRUE)
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'number', not 'logical'.

---

    Code
      test_function(x = "156")
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'number', not 'character'.

---

    Code
      test_function(x = list(156))
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'number', not 'list'.

---

    Code
      test_function(x = 156:157)
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must have length 1.

---

    Code
      test_function(x = integer(0))
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must have length 1.

---

    Code
      test_function(x = NA_integer_)
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: May not be NA.

---

    Code
      test_function(x = NULL)
    Condition
      Error in `test_function()`:
      ! Assertion on 'x' failed: Must be of type 'number', not 'NULL'.

# `param` must be a string

    Code
      needs_number(param = TRUE, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'logical'.

---

    Code
      needs_number(param = 156L, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'integer'.

---

    Code
      needs_number(param = list("string"), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'list'.

---

    Code
      needs_number(param = c("string", "second"), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must have length 1.

---

    Code
      needs_number(param = character(0), expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must have length 1.

---

    Code
      needs_number(param = NA_character_, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: May not be NA.

---

    Code
      needs_number(param = NULL, expr = identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be of type 'string', not 'NULL'.

# `param` must be one of tested function parameters

    Code
      needs_number("y", identity(x = 0L))
    Condition
      Error in `fails_for()`:
      ! Assertion on 'param' failed: Must be element of set {'x'}, but is 'y'.

# `na_ok` must be a flag

    Code
      needs_number(param = "x", expr = identity(x = 0L), na_ok = 156L)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'na_ok' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), na_ok = "TRUE")
    Condition
      Error in `needs_number()`:
      ! Assertion on 'na_ok' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), na_ok = list(
          TRUE))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'na_ok' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), na_ok = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'na_ok' failed: Must have length 1.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), na_ok = logical(0))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'na_ok' failed: Must have length 1.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), na_ok = NA)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'na_ok' failed: May not be NA.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), na_ok = NULL)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'na_ok' failed: Must be of type 'logical flag', not 'NULL'.

# `lower` must be a number

    Code
      needs_number(param = "x", expr = identity(x = 0L), lower = TRUE)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'lower' failed: Must be of type 'number', not 'logical'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), lower = "156")
    Condition
      Error in `needs_number()`:
      ! Assertion on 'lower' failed: Must be of type 'number', not 'character'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), lower = list(
          156))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'lower' failed: Must be of type 'number', not 'list'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), lower = 156:157)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'lower' failed: Must have length 1.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), lower = integer(0))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'lower' failed: Must have length 1.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), lower = NA_integer_)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'lower' failed: May not be NA.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), lower = NULL)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'lower' failed: Must be of type 'number', not 'NULL'.

# `upper` must be a number

    Code
      needs_number(param = "x", expr = identity(x = 0L), upper = TRUE)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'upper' failed: Must be of type 'number', not 'logical'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), upper = "156")
    Condition
      Error in `needs_number()`:
      ! Assertion on 'upper' failed: Must be of type 'number', not 'character'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), upper = list(
          156))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'upper' failed: Must be of type 'number', not 'list'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), upper = 156:157)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'upper' failed: Must have length 1.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), upper = integer(0))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'upper' failed: Must have length 1.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), upper = NA_integer_)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'upper' failed: May not be NA.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), upper = NULL)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'upper' failed: Must be of type 'number', not 'NULL'.

# `upper` must not be less than `lower`

    Code
      needs_number("x", identity(x = 0L), lower = 5L, upper = 3L)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'upper' failed: Element 1 is not >= 5.

# `finite` must be a flag

    Code
      needs_number(param = "x", expr = identity(x = 0L), finite = 156L)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'finite' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), finite = "TRUE")
    Condition
      Error in `needs_number()`:
      ! Assertion on 'finite' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), finite = list(
          TRUE))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'finite' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), finite = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'finite' failed: Must have length 1.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), finite = logical(0))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'finite' failed: Must have length 1.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), finite = NA)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'finite' failed: May not be NA.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), finite = NULL)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'finite' failed: Must be of type 'logical flag', not 'NULL'.

# `null_ok` must be a flag

    Code
      needs_number(param = "x", expr = identity(x = 0L), null_ok = 156L)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'integer'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), null_ok = "TRUE")
    Condition
      Error in `needs_number()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'character'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), null_ok = list(
          TRUE))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'list'.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), null_ok = c(TRUE, 
      FALSE))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'null_ok' failed: Must have length 1.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), null_ok = logical(0))
    Condition
      Error in `needs_number()`:
      ! Assertion on 'null_ok' failed: Must have length 1.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), null_ok = NA)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'null_ok' failed: May not be NA.

---

    Code
      needs_number(param = "x", expr = identity(x = 0L), null_ok = NULL)
    Condition
      Error in `needs_number()`:
      ! Assertion on 'null_ok' failed: Must be of type 'logical flag', not 'NULL'.

