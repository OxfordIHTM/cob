#'
#' Create a CoB bias bibliographic entry for a CFF file
#' 
#' @param md Path to CoB bias Markdown files.
#' @param url URL for CoB bias page.
#' 
#' @returns A character string of CITATION.cff reference entry.
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' cff_create_entry(md = "outputs/markdown/adherence-bias.md")
#' 
#' @export
#' 

cff_create_entry <- function(md, url) {
  x <- cite_get_line(md) |>
    cite_normalise()

  title <- cite_get_title(x, h1 = cite_get_h1(md))

  year <- cite_get_year(x)

  authors <- cite_get_author_string(x, title) |>
    cite_split_authors()

  cff_entry <- c(
    paste0("- type: generic"),
    paste0("  title: ", title),
    "  collection-title: Catalogue of Bias",
    paste0("  url: ", url),
    "  authors:",
    "  - name: Catalogue of Bias Collaboration",
    "    website: https://catalogofbias.org/",
    lapply(
      X = authors,
      FUN = function(x) {
        if (length(x) == 1) {
          paste0("  - name: ", x[1])
        } else {
          c(
            paste0("  - family-names: ", x[1]),
            paste0("    given-names: ", x[2])
          )
        }
      }
    ) |>
      unlist()
  )

  if (length(year) == 0) {
    cff <- cff_entry
  } else {
    cff <- c(
      cff_entry,
      paste0("  year: ", year)
    )
  }

  cff
}
