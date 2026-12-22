#'
#' Create CoB store on server for RAG
#' 
#' @param chunks
#' @param location
#' @param model
#' @param overwrite
#' 
#' @returns
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' 
#' @export
#' 

create_cob_store <- function(chunks, location, model, overwrite = FALSE) {
  ## Shutdown any existing connection to CoB store ----
  if (file.exists(location)) {
    duckdb::duckdb_shutdown(
      drv = duckdb::duckdb(dbdir = location)
    )
  }

  ## Shutdown created connection to prism store on exit ----
  on.exit(
    duckdb::duckdb_shutdown(
      drv = duckdb::duckdb(dbdir = location)
    )
  )

  ## If document store doesn't exist or overwrite ----
  if (overwrite | !file.exists(location)) {
    cob_store <- ragnar::ragnar_store_create(
      location = location,
      embed = function(x) ragnar::embed_ollama(x = x, model = model),
      overwrite = overwrite,
      name = "cob-store",
      title = "Catalogue of Bias Store"
    )

    lapply(
      X = chunks,
      FUN = function(x) ragnar::ragnar_store_insert(
        store = cob_store, chunks = x
      )
    )
  } else {
    ## If policy store exists and do not overwrite ----
    if (file.exists(location) & !overwrite) {
      cob_store <- ragnar::ragnar_store_connect(
        location = location, read_only = FALSE
      )

      lapply(
        X = chunks,
        FUN = function(x) ragnar::ragnar_store_update(
          store = cob_store, chunks = x
        )
      )
    }
  }

  ## Build store index ----
  ragnar::ragnar_store_build_index(store = cob_store)

  ## Return path to cob.duckdb ----
  location
}
