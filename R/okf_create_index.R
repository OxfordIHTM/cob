#'
#' Create OKF index.md file
#' 
#' @param md Path to CoB bias Markdown files.
#' @param path File path for the `index.md` file.
#' 
#' @returns File path of the created `index.md` file.
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' okf_create_index(md = cob_markdown_files, path = "cob-knowledge")
#' 
#' @export
#' 

okf_create_index <- function(md, path) {
  file_paths <- file.path(".", basename(md))

  index_path <- file.path(path, "index.md")

  bias_names <- lapply(
    X = md, 
    FUN = function(x) {
      readLines(x) |>
        (\(x) list(name = x[3], definition = x[5]))()
    }
  ) |>
    dplyr::bind_rows() |>
    dplyr::mutate(
      bias_line = sub(pattern = "\\# ", replacement = "* [", x = name) |>
      paste0("](", file_paths, ") - ", definition)
    ) |>
    dplyr::pull(bias_line) |>
    paste(collapse = "\n")

  index_text <- paste0(
    "# Catalogue of Bias Bundle\n\n",
    "The [Catalogue of Bias](https://catalogofbias.org/) is a collaborative, evolving resource dedicated to documenting the diversity, nature, and impact of biases that may arise throughout the design, conduct, analysis, and interpretation of health research.\n\n",
    "## Biases\n\n",
    bias_names
  ) |>
    strsplit(split = "\n") |>
    unlist()

  writeLines(text = index_text, con = index_path)

  index_path
}
