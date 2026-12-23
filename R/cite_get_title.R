#'
#' Get the bias title from a CoB citation line
#'
#' Uses the bold text in the citation if present, otherwise falls back to the
#' bias page title (H1).
#'
#' @param x A character string of normalised citation text, as returned by
#'   [cite_normalise()].
#' @param h1 A character string of the bias page title, as returned by
#'   [cite_get_h1()].
#'
#' @returns A character string of the bias title.
#'
#' @author Ernest Guevarra
#'
#' @examples
#' md <- "outputs/markdown/adherence-bias.md"
#' cite_get_line(md) |>
#'   cite_normalise() |>
#'   cite_get_title(h1 = cite_get_h1(md))
#'
#' @export
#'

cite_get_title <- function(x, h1) {
  bold <- regmatches(x = x, m = regexpr(pattern = "\\*\\*[^*]+\\*\\*", text = x))

  title <- if (length(bold) > 0) gsub(pattern = "\\*", replacement = "", x = bold) else h1

  title |>
    sub(pattern = "\\s*In:?\\s*$", replacement = "", x = _) |>
    sub(pattern = "[.\\s]+$", replacement = "", x = _, perl = TRUE)
}
