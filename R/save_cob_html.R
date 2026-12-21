#'
#' Save Catalogue of Bias HTML pages
#' 

save_cob_html <- function(url, directory, overwrite = FALSE) {
  page <- basename(url)

  file_name <- file.path(
    directory, 
    paste0("cob_page_", sprintf("%03d", as.numeric(page)), ".html")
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
