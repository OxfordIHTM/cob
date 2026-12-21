#'
#' Save Catalogue of Bias HTML pages
#' 

save_cob_html <- function(url, directory, overwrite = FALSE) {
  bias <- basename(url)

  file_name <- file.path(
    directory, 
    paste0(bias, ".html")
  )

  if (!overwrite && file.exists(file_name)) {
    warning("File already exists. Use overwrite = TRUE to replace it.")
    return(file_name)
  }

  download.file(
    url = url,
    destfile = file_name,
    quiet = TRUE,
    mode = "wb"
  )

  file_name
}
