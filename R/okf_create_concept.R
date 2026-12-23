#'
#' Create OKF concept Markdown for each bias
#' 
#' @param md Path to CoB bias Markdown files.
#' @param path File path for the created concept Markdown file.
#' @param write Logical. Should Markdown file be written to file? Default is
#'   FALSE.
#' 
#' @returns File path of the created concept Markdown file if `write = TRUE`.
#'   Otherwise, a character vector of the text for the concept Markdown file.
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' okf_create_concept(
#'   md = cob_markdown_file, path = "cob-knowledge"
#' )
#' 
#' @export
#' 

okf_create_concept <- function(md, path, write = FALSE) {
  file_path <- file.path(path, basename(md))

  bias_text <- readLines(md)

  front_matter <- c(
    "---",
    "type: bias",
    paste0(
      "title: ", sub(pattern = "\\# ", replacement = "", x = bias_text[3])
    ),
    paste0("description: ", bias_text[5]),
    paste0(
      "tags: [bias, ", 
      sub(pattern = "\\# ", replacement = "", x = bias_text[3]) |>
        sub(pattern = " bias", replacement = "", x = _) |>
        sub(pattern = " biases", replacement = "", x = _) |>
        tolower(),
      "]"
    ),
    paste0(
      "timestamp: ",
      strptime(Sys.time(), format = "%Y-%m-%d %H:%M:%S", tz = "GMT")
    ),
    "---"
  ) |>
    paste(collapse = "\n")

  md_text <- c(
    paste0(front_matter, "\n\n") |>
      strsplit(split = "\n") |>
      unlist(),
    bias_text
  )

  if (write) {
    writeLines(text = md_text, con = file_path)
    file_path
  } else {
    md_text
  }
}
