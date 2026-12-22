#'
#' Create and store a markdown document
#' 
#' @param markdown_text A character string or `ragnar::MarkdownDocument` of text
#'   extracted from a Catalogue of Bias web page for a bias.
#' @param bias_url A corresponding URL for the bias from which
#'   `markdown_text` has been extracted from.
#' @param directory A character value for the directory to store/save the
#'   created markdown document.
#' 
#' @returns A file path to the stored/saved markdown document.
#' 
#' @author Ernest Guevarra
#' 
#' @export
#' 

create_markdown_doc <- function(markdown_text,
                                bias_url,
                                directory,
                                overwrite = FALSE) {
  ## Get bias name ----
  bias_name <- basename(bias_url)

  ## Create file_path for markdown doc ----
  file_path <- file.path(directory, paste0(bias_name, ".md"))

  ## When overwrite = FALSE and file_path already exists ----
  if (!overwrite && file.exists(file_path)) {
    warning(
      "File already exists. Use overwrite = TRUE to replace it."
    )
  
    return(file_path)
  } 
  
  ## Format markdown text and then write to md file ----
  strsplit(x = as.character(markdown_text), split = "\n")[[1L]] |>
    writeLines(con = file_path)
  
  ## Return file path ----
  file_path
}
