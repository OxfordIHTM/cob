#'
#' Get the author text from a CoB citation line
#'
#' Removes the "Catalogue of Bias Collaboration" prefix (and its variants),
#' the title, the venue ("In: Catalogue of Bias ...") and any URL, leaving
#' only the author names.
#'
#' @param x A character string of normalised citation text, as returned by
#'   [cite_normalise()].
#' @param title A character string of the bias title, as returned by
#'   [cite_get_title()].
#'
#' @returns A character string of the author names, as written in the
#'   citation.
#'
#' @author Ernest Guevarra
#'
#' @examples
#' md <- "outputs/markdown/adherence-bias.md"
#' x <- cite_get_line(md) |> cite_normalise()
#' cite_get_author_string(x, title = cite_get_title(x, h1 = cite_get_h1(md)))
#'
#' @export
#'

cite_get_author_string <- function(x, title) {
  x <- gsub(pattern = "\\*", replacement = "", x = x)

  ## Remove collaboration prefix and its spelling/punctuation variants ----
  x <- sub(
    pattern = "^Catalogue of Bias(es)?( Collab[a-z]+)?\\s*[.,;]\\s*",
    replacement = "", x = x, ignore.case = TRUE
  )

  ## Split on every occurrence of the title (it can come before or after) ----
  x <- strsplit(x = gsub(pattern = title, replacement = "|", x = x, fixed = TRUE),
                split = "|", fixed = TRUE)[[1]]

  ## Drop URL and venue from each piece; the author list is the longest ----
  x <- sub(
    pattern = "https?://\\S*|\\bIn:?(\\s.*)?$|(Sackett )?Catalog(ue)? of.*$",
    replacement = "", x = x, ignore.case = TRUE, perl = TRUE
  )

  x <- x[which.max(nchar(trimws(x)))]

  trimws(gsub(pattern = "^[.,;\\s]+|[.,;\\s]+$", replacement = "", x = x, perl = TRUE))
}
