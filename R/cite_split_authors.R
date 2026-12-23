#'
#' Split CoB citation author text into family and given names
#'
#' Handles `Spencer EA`, `Wu, AD`, `Butler, AR.`, `Carl Heneghan`,
#' `Nicholas J. Devito`, `&`/`and` separators, and missing commas
#' (`Aronson JK Heneghan C`).
#'
#' @param s A character string of author names, as returned by
#'   [cite_get_author_string()].
#'
#' @returns A list with one element per author, each a list with `family` and
#'   `given` names. An empty list if `s` is empty.
#'
#' @author Ernest Guevarra
#'
#' @examples
#' cite_split_authors("Spencer EA, Heneghan C, and Aronson JK")
#' cite_split_authors("Wu, AD, McPherson, K")
#'
#' @export
#'

cite_split_authors <- function(s) {
  if (!nzchar(s)) return(list())

  initials_re <- "^[A-Z]{1,3}\\.?$|^([A-Z]\\.){1,3}$"

  ## Split on separators ----
  tokens <- strsplit(x = s, split = "\\s*(,|;|&|\\band\\b)\\s*")[[1]] |>
    trimws() |>
    sub(pattern = "\\.$", replacement = "", x = _)

  tokens <- tokens[nzchar(tokens)]

  ## Re-attach "Wu, AD"-style initials to the preceding surname ----
  names <- character()

  for (token in tokens) {
    if (
      grepl(pattern = initials_re, x = token) && length(names) > 0 &&
        !grepl(pattern = " [A-Z]{1,3}$", x = names[length(names)])
    ) {
      names[length(names)] <- paste(names[length(names)], token)
    } else {
      names <- c(names, token)
    }
  }

  ## Split missing-comma runs: "Aronson JK Heneghan C" -> two names ----
  names <- lapply(
    X = names,
    FUN = function(n) {
      m <- regmatches(
        x = n,
        m = gregexpr(
          pattern = "\\S.*?\\s[A-Z]{1,3}(?=\\s|$)|^[^A-Z]*$|.+$",
          text = n, perl = TRUE
        )
      )[[1]]

      if (length(m) > 1 && all(grepl(pattern = " [A-Z]{1,3}$", x = m[-length(m)]))) m else n
    }
  ) |>
    unlist() |>
    trimws()

  ## Assign family and given names ----
  lapply(
    X = names,
    FUN = function(n) {
      w <- strsplit(x = n, split = " ")[[1]]

      if (length(w) > 1 && grepl(pattern = initials_re, x = w[length(w)])) {
        ## Surname followed by initials, e.g. "Spencer EA" ----
        list(
          family = paste(w[-length(w)], collapse = " "),
          given = gsub(pattern = "\\.", replacement = "", x = w[length(w)])
        )
      } else {
        ## Full given name(s) followed by surname, e.g. "Carl Heneghan" ----
        list(
          family = w[length(w)],
          given = paste(w[-length(w)], collapse = " ")
        )
      }
    }
  )
}
