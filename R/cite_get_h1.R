#'
#' Get the page title (H1) from a CoB bias Markdown file
#'
#' @param md Path to a CoB bias Markdown file.
#'
#' @returns A character string of the bias page title, excluding the
#'   `"| Catalog of Bias"` document title heading.
#'
#' @author Ernest Guevarra
#'
#' @examples
#' cite_get_h1(md = "outputs/markdown/adherence-bias.md")
#'
#' @export
#'

cite_get_h1 <- function(md) {
  bias_text <- readLines(md, warn = FALSE, encoding = "UTF-8")

  grep(pattern = "^# ", x = bias_text, value = TRUE) |>
    (\(x) x[!grepl(pattern = "\\| Catalog", x = x)][1])() |>
    sub(pattern = "^# ", replacement = "", x = _) |>
    trimws()
}
