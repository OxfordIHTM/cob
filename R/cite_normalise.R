#'
#' Normalise a CoB citation line
#' 
#' Replaces non-breaking spaces and invisible characters with plain spaces,
#' collapses repeated whitespace, and turns Markdown links `[text](url)` into
#' their text.
#' 
#' @param x A character string of the raw citation text, as returned by
#'   [cite_get_line()].
#' 
#' @returns A character string of the normalised citation text.
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' cite_get_line(md = "outputs/markdown/adherence-bias.md") |>
#'   cite_normalise()
#' 
#' @export
#' 

cite_normalise <- function(x) {
  x |>
    gsub(pattern = "\\[([^]]*)\\]\\([^)]*\\)", replacement = "\\1", x = _) |>
    gsub(pattern = "[\u00a0\u200e\u200b<>\u203a]", replacement = " ", x = _) |>
    gsub(pattern = "\\s+", replacement = " ", x = _) |>
    trimws()
}
