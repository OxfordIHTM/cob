#'
#' Create an OKF knowledge bundle for CoB
#' 
#' @param location Directory path to create the OKF knowledge bundle in.
#'   Directory will be created if it doesn't exist.
#' @param md Path to CoB bias Markdown files.
#' @param index A character vector of text for the `index.md` Markdown file.
#' @param concept A character vector of text for the concepts Markdown files.
#' @param updates A character vector of text for the `log.md` Markdown file.
#' @param compressed Logical. Should the CoB knowledge bundle be compressed?
#'   Default is TRUE.
#' 
#' @returns A file path to the compressed (if `compressed = TRUE`) OKF CoB
#'   knowledge bundle. Otherwise, a directory path to the OKF CoB knowledge
#'   bundle.
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' okf_create_bundle(
#'   location = "cob-knowledge",
#'   md = cob_markdown_files,
#'   index = cob_knowledge_index_text,
#'   concept = cob_knowledge_concept_text,
#'   updates = cob_knowledge_updates_text
#' )
#' 
#' @export
#' 

okf_create_bundle <- function(location, md,
                              index, concept, updates,
                              compressed = TRUE) {
  ## Check if location exists and create if not ----
  if (!dir.exists(location)) {
    dir.create(path = location)
  }

  ## Create index.md ----
  writeLines(text = index, con = file.path(location, "index.md"))

  ## Create concept Markdowns ----
  Map(
    f = writeLines,
    text = concept,
    con = file.path(location, basename(md))
  )

  ## Create log.md ----
  writeLines(
    text = updates, con = file.path(location, "log.md")
  )

  if (compressed) {
    zip(
      zipfile = "cob-knowledge.zip", 
      files = list.files(path = location, full.names = TRUE)
    )
    "cob-knowledge.zip"
  } else {
    "cob-knowledge"
  }
}
