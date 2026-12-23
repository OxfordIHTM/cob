# Catalogue of Biases (CoB) extraction, embedding, and indexing pipeline -------


## Load libraries and custom functions ----
suppressPackageStartupMessages(source("packages.R"))
for (f in list.files(here::here("R"), full.names = TRUE)) source (f)


## Text targets ----
text_targets <- tar_plan(
  ### Create CoB website bias page index URLs ----
  tar_target(
    name = cob_page_index_urls,
    command = cob_create_index_urls()
  ),

  ### Get the website URLs for each bias page ----
  tar_target(
    name = cob_bias_urls,
    command = cob_get_urls(page_index_url = cob_page_index_urls)
  ),

  ### Download the HTML for each bias page ----
  tar_target(
    name = cob_html_downloads,
    command = cob_save_html(url = cob_bias_urls, directory = "data-raw/html"),
    pattern = map(cob_bias_urls),
    format = "file"
  ),

  ### Extract the text as Markdown from each bias page ----
  tar_target(
    name = cob_markdown_text,
    command = cob_get_text(path = cob_html_downloads, origin = cob_bias_urls),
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
    command = cob_create_store(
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
    name = cob_knowledge_index_text,
    command = okf_create_index(
      md = cob_markdown_files, path = cob_bundle_location, write = FALSE
    )
  ),

  tar_target(
    name = cob_knowledge_concept_text,
    command = okf_create_concept(
      md = cob_markdown_files, path = cob_bundle_location, write = FALSE
    ),
    pattern = map(cob_markdown_files),
    iteration = "list"
  ),

  tar_target(
    name = cob_knowledge_updates,
    command = list(
      list("2012-12-23" = "Edited the **Cite as** section of each bias markdown to reflect the correct URL for bias page."),
      list("2026-12-22" = "Initial bundle with 83 bias concepts")
    )
  ),

  tar_target(
    name = cob_knowledge_updates_log_text,
    command = okf_create_log(
      path = cob_bundle_location,
      updates = cob_knowledge_updates
    )
  ),

  tar_target(
    name = cob_knowledge_bundle,
    command = okf_create_bundle(
      location = cob_bundle_location,
      md = cob_markdown_files,
      index = cob_knowledge_index_text,
      concept = cob_knowledge_concept_text,
      updates = cob_knowledge_updates_log_text,
      compressed = TRUE
    )
  )
)


## Citation targets ----
cff_targets <- tar_plan(
  tar_target(
    name = cff_reference_text,
    command = cff_create_entry(
      md = cob_markdown_files,
      url = cob_bias_urls
    ),
    pattern = map(cob_markdown_files, cob_bias_urls)
  ),

  tar_target(
    name = cff_citation,
    command = cff_cite(
      version = "0.0.0.9003",
      references = cff_reference_text
    )
  )
)


## Output targets ----
output_targets <- tar_plan(
  tar_target(
    name = cob_markdown_files,
    command = cob_create_markdown(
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
