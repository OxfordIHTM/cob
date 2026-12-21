# Catalogue of Biases (CoB) extraction, embedding, and indexing pipeline -------


## Load libraries and custom functions ----
suppressPackageStartupMessages(source("packages.R"))
for (f in list.files(here::here("R"), full.names = TRUE)) source (f)


## Data targets ----
data_targets <- tar_plan(
  tar_target(
    name = cob_page_index_urls,
    command = create_cob_index_urls()
  ),

  tar_target(
    name = cob_bias_urls,
    command = get_cob_urls(page_index_url = cob_page_index_urls)
  ),

  tar_target(
    name = cob_html_downloads,
    command = save_cob_html(url = cob_bias_urls, directory = "data-raw/html"),
    pattern = map(cob_bias_urls),
    format = "file"
  ),

  tar_target(
    name = cob_text,
    command = ragnar::read_as_markdown(
      path = cob_html_downloads, origin = cob_bias_urls,
      html_zap_selectors = c(
        "header", "#mainMenu", ".table", ".table_content", ".btn.blue",
        ".jll-article", ".widget", ".printonly", "#comments", "footer"
      )
    ),
    pattern = map(cob_html_downloads, cob_bias_urls),
    iteration = "list"
  ),

  tar_target(
    name = cob_text_markdown,
    command = create_markdown_doc(
      markdown_text = as.character(cob_text), bias_url = cob_bias_urls,
      directory = "outputs/markdown"
    ),
    pattern = map(cob_text, cob_bias_urls)
  )
)


## Processing targets ----
processing_targets <- tar_plan(
  
)


## Analysis targets ----
analysis_targets <- tar_plan(
  
)


## Output targets ----
output_targets <- tar_plan(
  
)


## Reporting targets ----
report_targets <- tar_plan(
  
)


## Deploy targets ----
deploy_targets <- tar_plan(
  
)


## List targets ----
all_targets()
