#'
#' Get maximum page numbers of a paginated Catalogue of Bias URL
#' 

get_max_page <- function(base_url) {
  rvest::session(base_url) |>
    rvest::html_elements(css = ".column ul li a") |>
    rvest::html_attr("href") |>
    grepv(pattern = "page", x = _) |>
    (\(x)
      {
        match_pattern <- regexpr("[0-9]", x)
        regmatches(x = x, m = match_pattern) |>
          as.numeric() |>
          max()
      }
    )()
}
