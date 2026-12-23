#'
#' Create CFF citation
#' 

cff_cite <- function(version, 
                     release_date = Sys.Date(),
                     references) {

  cff <- c(
    "cff-version: 1.2.0",
    'message: "If you use the code, written text, or data in this repository, please cite it using these metadata:"',
    "authors:",
    "  - family-names: Guevarra",
    "    given-names: Ernest",
    "    orcid: https://orcid.org/0000-0002-4887-4415",
    "contact:",
    '  - affiliation: "University of Oxford"',
    "    email: ernest@guevarra.io",
    "    family-names: Guevarra",
    "    given-names: Ernest",
    'title: "cob: A machine-actionable knowledge base of the Catalogue of Bias"',
    "repository-code: https://github.com/OxfordIHTM/cob",
    "license: GPL-3.0-or-later",
    paste0("date-released: ", release_date),
    paste0("version: ", version),
    "identifiers:",
    "  - type: doi",
    "    value: 10.5281/zenodo.24822760",
    "references:",
    references
  )

  writeLines(text = cff, con = "CITATION.cff")
}
