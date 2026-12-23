# Catalogue of Biases (CoB) extraction, embedding, and indexing pipeline -------


## Load libraries and custom functions ----
suppressPackageStartupMessages(source("packages.R"))
for (f in list.files(here::here("R"), full.names = TRUE)) source (f)


## Text targets ----
text_targets <- tar_plan(
  ### Create CoB website bias page index URLs ----
  tar_target(
    name = cob_page_index_urls,
    command = create_cob_index_urls()
  ),

  ### Get the website URLs for each bias page ----
  tar_target(
    name = cob_bias_urls,
    command = get_cob_urls(page_index_url = cob_page_index_urls)
  ),

  ### Download the HTML for each bias page ----
  tar_target(
    name = cob_html_downloads,
    command = save_cob_html(url = cob_bias_urls, directory = "data-raw/html"),
    pattern = map(cob_bias_urls),
    format = "file"
  ),

  ### Extract the text as Markdown from each bias page ----
  tar_target(
    name = cob_markdown_text,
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

  ### Chunk the text into smaller pieces for embedding ----
  tar_target(
    name = cob_markdown_chunks,
    command = ragnar::markdown_chunk(
      md = cob_markdown_text, segment_by_heading_levels = 1
    ),
    pattern = map(cob_markdown_text),
    iteration = "list"
  )
)


## LLM embedding targets ----
llm_targets <- tar_plan(
  ### Ollama embedding model - gemma ----
  local_gemma_embedding_model = "embeddinggemma-2:740m",

  ### CoB knowledge store location ----
  cob_knowledge_store_location = "cob.duckdb",

  ### Insert the CoB markdown chunks into the knowledge store ----
  tar_target(
    name = cob_knowledge_store,
    command = create_cob_store(
      chunks = cob_markdown_chunks,
      location = cob_knowledge_store_location,
      model = local_gemma_embedding_model,
      overwrite = FALSE
    ),
    format = "file"
  )
)


## CoB knowledge bundle targets ----
bundle_targets <- tar_plan(
  cob_bundle_location = "cob-knowledge",

  tar_target(
    name = cob_knowledge_index_file,
    command = okf_create_index(
      md = cob_markdown_files, path = cob_bundle_location
    ),
    format = "file"
  ),

  tar_target(
    name = cob_knowledge_concept_files,
    command = okf_create_concept(
      md = cob_markdown_files, path = cob_bundle_location
    ),
    pattern = map(cob_markdown_files),
    format = "file"
  ),

  tar_target(
    name = cob_knowledge_updates,
    command = list(
      list("2026-12-23" = "Initial bundle with 83 bias concepts")
    )
  ),

  tar_target(
    name = cob_knowledge_updates_log_file,
    command = okf_create_log(
      path = cob_bundle_location,
      updates = cob_knowledge_updates
    ),
    format = "file"
  )
)


## Output targets ----
output_targets <- tar_plan(
  tar_target(
    name = cob_markdown_files,
    command = create_markdown_doc(
      markdown_text = cob_markdown_text, bias_url = cob_bias_urls,
      directory = "outputs/markdown"
    ),
    pattern = map(cob_markdown_text, cob_bias_urls),
    format = "file"
  )
)


## Reporting targets ----
report_targets <- tar_plan(
  
)


## List targets ----
all_targets()
