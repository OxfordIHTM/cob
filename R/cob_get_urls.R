#'
#' Get Catalogue of Bias bias page URLs
#' 
#' @param page_index_url A character string of the Catalogue of Bias bias
#'   page URL.
#' 
#' @return A character vector of Catalogue of Bias bias page URLs.
#' 
#' @rdname get_cob_url
#' @export
#' 

cob_get_url <- function(page_index_url) {
  .session <- rvest::session(page_index_url)

  bias_urls <- .session |>
    rvest::html_elements(".blog-post .blog-content .read a") |>
    rvest::html_attr("href")

  bias_urls
}


#'
#' @rdname get_cob_url
#' @export
#'

cob_get_urls <- function(page_index_url) {
  lapply(
    X = page_index_url,
    FUN = cob_get_url
  ) |>
    unlist()
}
