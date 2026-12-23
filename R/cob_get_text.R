#'
#' Get text from CoB bias page using `{ragnar}`
#' 
#' @param path A file path to the downloaded HTML page for the Cob bias.
#' @param origin The URL for the CoB bias page online.
#' 
#' @returns A `ragnar::MarkdownDocument` of extracted text from the CoB HTML
#'   page.
#' 
#' @examples
#' cob_get_text(path = cob_html_downloads, origin = cob_bias_urls)
#'
#' @export
#'  

cob_get_text <- function(path, origin) {
  md_text <- ragnar::read_as_markdown(
    path = path, origin = origin,
    html_zap_selectors = c(
      "header", "#mainMenu", ".table", ".table_content", ".btn.blue",
      ".jll-article", ".widget", ".printonly", "#comments", "footer"
    )
  )

  cite_line <- regmatches(
    x = as.character(md_text),
    m = regexpr(
      pattern = "Catalogue of [^\n]+",
      text = as.character(md_text)
    )
  )

  current_url <- regmatches(
    x = cite_line,
    m = regexpr(
      pattern = "www\\.\\S+|https\\S+|\\[https\\S+",
      text = cite_line
    )
  )
  
  if (length(current_url) == 0) {
    cite_line_updated <- paste0(cite_line, " ", origin)

    md_text_updated <- sub(
      pattern = "Catalogue of [^\n]+",
      replacement = cite_line_updated,
      x = as.character(md_text)
    ) |>
      ragnar::MarkdownDocument(origin = origin)
  } else {
    if (current_url == origin) {
      md_text_updated <- md_text
    } else {
      m <- ifelse(
        grepl(pattern = "preview=true", x = cite_line),
        "\\[https://catalogofbias\\.org/biases/[^/]+/\\]\\(https://catalogofbias\\.org/\\?post_type=biases&p=[0-9]+&preview=true\\)",
        "www\\.\\S+|https\\S+"
      )

      pattern <- ifelse(
        m == "www\\.\\S+|https\\S+",
        eval(parse(text = "regmatches(x = cite_line, m = regexpr(pattern = m, text = cite_line))")),
        m
      )

      md_text_updated <- sub(
        pattern = pattern,
        replacement = origin,
        x = as.character(md_text)
      ) |>
        ragnar::MarkdownDocument(origin = origin)
    }
  }

  md_text_updated
}
