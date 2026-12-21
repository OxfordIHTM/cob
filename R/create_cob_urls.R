#'
#' Create Catalogue of Bias URLs
#' 
#' 

create_cob_urls <- function(base_url = "https://catalogofbias.org/biases") {
  pages <- seq_len(get_max_page(base_url))

  urls <- file.path(
    base_url,
    paste0("page/", pages)
  )

  urls
}

