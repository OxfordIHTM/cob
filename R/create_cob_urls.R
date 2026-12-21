#'
#' Create Catalogue of Bias page index URLs
#' 
#' 

create_cob_index_urls <- function(base_url = "https://catalogofbias.org/biases") {
  pages <- seq_len(get_max_page(base_url))

  page_urls <- file.path(
    base_url,
    paste0("page/", pages)
  )

  page_urls
}

