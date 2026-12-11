make_vector <- function(mode, length = 4L, any_na = FALSE, all_na = FALSE) {
  if (is.null(mode)) {
    # Any mode works if `NULL`, so pick the most generic one
    mode <- "atomic"
  }

  ret <- switch(
    mode,
    logical = rep(TRUE, times = length),
    integer = rep(12L, times = length),
    integerish = rep(12, times = length),
    double = ,
    numeric = ,
    atomic = rep(3.5, times = length),
    complex = rep(2 + 4i, times = length),
    character = rep("a", times = length),
    list = rep(list(1:4), times = length)
  )

  if (any_na) {
    ret[1L] <- NA
  }

  if (all_na) {
    ret[seq_len(length)] <- NA
  }

  ret
}
