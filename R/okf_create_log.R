#'
#' Create OKF log.md file
#' 
#' @param path File path for the `log.md` file.
#' @param updates A list of updates to the CoB OKF bundle.
#' @param write Logical. Should `log.md` file be written to file? Default is
#'   FALSE.
#' 
#' @returns File path of the created `log.md` file if `write = TRUE`. Otherwise,
#'   a character vector of text for `log.md`. 
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' okf_create_log(path = "cob-knowledge")
#' 
#' @export
#' 

okf_create_log <- function(path, updates, write = FALSE) {
  log_path <- file.path(path, "log.md")

  log_text <- paste0(
    "# CoB Knowledge Bundle Update Log\n\n",
    lapply(
      X = updates,
      FUN = function(x) {
        paste0(
          paste0("## ", names(x), "\n\n"), 
          paste(paste0("* ", x[[1]]), collapse = "\n")
        )
      }
    ) |>
      paste(collapse = "\n\n") |>
      unlist()    
  ) |>
    strsplit(split = "\n") |>
    unlist()
  
  if (write) {
    writeLines(text = log_text, con = log_path)
    log_path
  } else {
    log_text
  }
}
