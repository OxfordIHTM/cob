#'
#' Get the publication year from a CoB citation line
#'
#' @param x A character string of normalised citation text, as returned by
#'   [cite_normalise()].
#'
#' @returns A character string of the first standalone four-digit year found
#'   before any URL, or `NA` if the citation has no year.
#'
#' @author Ernest Guevarra
#'
#' @examples
#' cite_get_line(md = "outputs/markdown/adherence-bias.md") |>
#'   cite_normalise() |>
#'   cite_get_year()
#'
#' @export
#'

cite_get_year <- function(x) {
  x <- sub(pattern = "https?://.*$", replacement = "", x = x)

  year <- regmatches(
    x = x,
    m = regexpr(pattern = "(?<!\\d)(19|20)\\d{2}(?!\\d)", text = x, perl = TRUE)
  )

  if (length(year) > 0) year else NA_character_
}
