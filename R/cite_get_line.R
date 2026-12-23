#'
#' Get the citation line from a CoB bias Markdown file
#'
#' @param md Path to a CoB bias Markdown file.
#'
#' @returns A character string of the raw citation text: the first non-blank
#'   line after the **Cite as** heading.
#'
#' @author Ernest Guevarra
#'
#' @examples
#' cite_get_line(md = "outputs/markdown/adherence-bias.md")
#'
#' @export
#'

cite_get_line <- function(md) {
  bias_text <- readLines(md, warn = FALSE, encoding = "UTF-8")

  cite_heading <- grep(pattern = "^\\s*#+\\s*Cite as", x = bias_text)[1]

  bias_text[(cite_heading + 1):length(bias_text)] |>
    (\(x) x[nzchar(trimws(x))][1])() |>
    trimws()
}
