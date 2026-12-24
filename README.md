
<!-- README.md is generated from README.Rmd. Please edit that file -->

# cob: A machine-actionable knowledge base of the Catalogue of Bias <img src="https://github.com/OxfordIHTM/ihealth-images/blob/main/ihealth/cob.png?raw=true" width="200" align="right" />

<!-- badges: start -->

[![Project Status: WIP – Initial development is in progress, but there
has not yet been a stable, usable release suitable for the
public.](https://www.repostatus.org/badges/latest/wip.svg)](https://www.repostatus.org/#wip)
[![version](https://img.shields.io/badge/version-v0.1.0-blue)](https://github.com/OxfordIHTM/seypol/releases/tag/v0.1.0)
[![License for
code](https://img.shields.io/badge/license_for_code-GPL3.0-blue)](https://opensource.org/licenses/gpl-3.0.html)
[![License for written
text](https://img.shields.io/badge/license_for_writing-CC_BY_4.0-blue)](https://creativecommons.org/licenses/by/4.0/)
[![License for
data](https://img.shields.io/badge/license_for_data-CC0-blue)](https://creativecommons.org/public-domain/cc0/)
[![create cob
bundle](https://github.com/OxfordIHTM/cob/actions/workflows/create-cob-bundle.yml/badge.svg)](https://github.com/OxfordIHTM/cob/actions/workflows/create-cob-bundle.yml)
[![DOI](https://zenodo.org/badge/github/1505572584.svg)](https://doi.org/10.5281/zenodo.25543538)
<!-- badges: end -->

This repository is a
[`{targets}`](https://docs.ropensci.org/targets/)-based,
[`{renv}`](https://rstudio.github.io/renv/articles/renv.html)-enabled,
and large language model (LLM)-assisted
[`R`](https://cran.r-project.org/) workflow for curating and managing
the [University of Oxford](https://www.ox.ac.uk) [Nuffield Department of
Primary Care Health Sciences](https://www.phc.ox.ac.uk/) [Centre for
Evidence-Based Medicine](https://www.cebm.ox.ac.uk/)’s [Catalogue of
Bias](https://catalogofbias.org) into a machine-actionable database.

## About the Project

The [Catalogue of Bias](https://catalogofbias.org/) is a collaborative,
evolving resource dedicated to documenting the diversity, nature, and
impact of biases that may arise throughout the design, conduct,
analysis, and interpretation of health research. Building on David
Sackett’s seminal 1979 paper *Bias in Analytic Research* and his
recommendation for the continued development of an annotated catalogue
of bias, the Catalogue provides definitions, illustrative examples,
descriptions of the potential magnitude and direction of bias, and
approaches to its prevention or mitigation. Established in 2017, the
Catalogue of Bias Collaboration seeks to strengthen the recognition,
understanding, and critical appraisal of bias in research and support
the appropriate interpretation and application of evidence in healthcare
decision-making. The [`cob`](https://github.com/OxfordIHTM/cob) project
transforms the [Catalogue of Bias](https://catalogofbias.org/) into a
structured, machine-actionable knowledge base, extending its
accessibility and utility beyond conventional human-readable formats to
support computational knowledge retrieval, integration, and reuse.

By curating this body of methodological knowledge into an [Open
Knowledge Format (OKF)](https://okf.md/) knowledge bundle and a vector
database, the `cob` project extends the original endeavour into the
domain of machine-actionable knowledge representation, enabling semantic
search, computational reuse, and retrieval-augmented generation (RAG)
applications. In doing so, `cob` aims to facilitate the systematic
integration of knowledge about bias into AI-enabled research workflows,
critical appraisal, evidence synthesis, and evidence-informed healthcare
decision-making.

## Repository Structure

The project repository is structured as follows:

    cob
        |-- .github/
        |-- R/
        |-- data/
        |-- data-raw/
        |-- outputs/
        |-- R/
        |-- renv/
        |-- reports/
        |-- _targets.R
        |-- .Rprofile
        |-- packages.R
        |-- renv.lock

- `.github` contains project testing and automated deployment of outputs
  workflows via continuous integration and continuous deployment (CI/CD)
  using Github Actions.

- `data/` contains intermediate and final data outputs produced by the
  workflow.

- `data-raw/` contains raw datasets or sources of data, usually either
  downloaded from source or added manually, that are used in the
  project.

- `outputs/` contains compiled reports, figures, and other outputs
  produced by the workflow.

- `R/` contains functions developed/created specifically for use in this
  workflow.

- `renv/` contains `renv` package specific files and directories used by
  the package for maintaining R package dependencies within the project.
  The directory `renv/library`, is a library that contains all packages
  currently used by the project. This directory, and all files and
  sub-directories within it, are all generated and managed by the `renv`
  package. Users should not change/edit these manually.

- `reports/` contains literate code for R Markdown and/or Quarto reports
  rendered in the workflow.

- `_targets.R` file defines the steps in the workflow’s data ingest,
  data processing, data analysis, and reporting pipeline.

- `.Rprofile` file is a project R profile generated when initiating
  `renv` for the first time. This file is run automatically every time R
  is run within this project, and `renv` uses it to configure the R
  session to use the `renv` project library.

- `packages.R` file lists out all R package dependencies required by the
  workflow.

- `renv.lock` file is the `renv` lockfile which records enough metadata
  about every package used in this project that it can be re-installed
  on a new machine. This file is generated by the `renv` package and
  should not be changed/edited manually.

## Reproducibility

### System dependencies

This project requires the following system dependencies:

#### `DuckDB`

This project depends on the
[`{ragnar}`](https://ragnar.tidyverse.org/index.html) package which
requires `DuckDB`, a free, open-source, in-process relational database
management system designed specifically for fast analytical query
workloads using a columnar-vectorized execution engine. With zero
external dependencies and broad portability across major operating
systems, programming languages, and web browsers, it provides rich SQL
support, ACID transactional guarantees, and seamless integration for
interactive data analysis. When installing `{ragnar}`, the R package
[`{duckdb}`](https://github.com/duckdb/duckdb-r) which provides R
bindings to `DuckDB`, is also installed which in turn installs `DuckDB`
into the system. This is the most reliable way to get `DuckDB` installed
in the context of use with the R ecosystem.

#### `quarto`

This project uses v1.11.10 of [`quarto`](https://quarto.org/)
open-source scientific and technical publishing system. Instructions on
how to download and install `quarto` can be found
[here](https://quarto.org/docs/get-started/).

#### `ollama`

This project uses [`ollama`](https://ollama.com/) to serve open large
language models locally. Instructions on how to download and install
`ollama` can be found [here](https://ollama.com/download). This project
specifically uses the following open source model available via
`ollama`:

| **Model Name** | **RAM size** | **Context Window** | **Capabilities** |
|:---|---:|---:|:---|
| `embeddinggemma-2:740m` | 1.3GB | 256,000 tokens | vision, embedding, audio |

The `embeddinggemma-2:740m` model is used for text embedding to create
the CoB knowledge vector database that can be used for RAG processes.

Once `ollama` is installed, pull the `embeddinggemma-2:740m` model into
your local machine.

``` bash
ollama pull embeddinggemma-2:740m
```

The required random access memory (RAM) size for this model is only
1.3GB so a machine with at least 8GB of RAM is recommended. This
embedding model can be used in a machine without a graphical processing
unit (GPU).

### R version

This project is built using `R 4.6.2`. To manage R versions, it is
recommended to use [`rig`](https://github.com/r-lib/rig) - an R
installation manager - to be able to install multiple versions of R and
switch between them as needed.

### R package dependencies

This project uses the `{renv}` framework to record R package
dependencies and versions. Packages and versions used are recorded in
`renv.lock` and code used to manage dependencies is in the `renv`
directory and other files in the root project directory.

On starting an R session in the working directory of this repository,
first run

``` r
renv::restore()
```

to install R package dependencies. This is only done once when the
project is being initiated for the first time by a user.

### The workflow

The current workflow has the following steps:

``` mermaid
graph LR
  style Graph fill:#FFFFFF00,stroke:#000000;
  subgraph Graph
    direction LR
    x50c76526354b738d["cff_reference_text"]:::skipped --> x494b3dce67df3682(["cff_citation"]):::completed
    x9163647b1172bde4(["cob_bias_urls"]):::skipped --> x50c76526354b738d["cff_reference_text"]:::skipped
    xdd7abb1841098ba7["cob_markdown_files"]:::skipped --> x50c76526354b738d["cff_reference_text"]:::skipped
    x740727bfb2bb4dbf(["cob_page_index_urls"]):::skipped --> x9163647b1172bde4(["cob_bias_urls"]):::skipped
    x9163647b1172bde4(["cob_bias_urls"]):::skipped --> x2cda8c4445b2e2a5["cob_html_downloads"]:::skipped
    x8bc787d78b2d8fca(["cob_knowledge_index_text"]):::queued --> xaaa6ad3652b48e49(["cob_knowledge_bundle"]):::queued
    x128c5da33d56f2a5(["cob_bundle_location"]):::queued --> xaaa6ad3652b48e49(["cob_knowledge_bundle"]):::queued
    x84442cc8ba0f32ad["cob_knowledge_concept_text"]:::queued --> xaaa6ad3652b48e49(["cob_knowledge_bundle"]):::queued
    xdd7abb1841098ba7["cob_markdown_files"]:::skipped --> xaaa6ad3652b48e49(["cob_knowledge_bundle"]):::queued
    x70b7b93046583b3d(["cob_knowledge_updates_log_text"]):::queued --> xaaa6ad3652b48e49(["cob_knowledge_bundle"]):::queued
    x128c5da33d56f2a5(["cob_bundle_location"]):::queued --> x84442cc8ba0f32ad["cob_knowledge_concept_text"]:::queued
    xdd7abb1841098ba7["cob_markdown_files"]:::skipped --> x84442cc8ba0f32ad["cob_knowledge_concept_text"]:::queued
    xdd7abb1841098ba7["cob_markdown_files"]:::skipped --> x8bc787d78b2d8fca(["cob_knowledge_index_text"]):::queued
    x128c5da33d56f2a5(["cob_bundle_location"]):::queued --> x8bc787d78b2d8fca(["cob_knowledge_index_text"]):::queued
    x3015a1c7f4959cd2(["cob_knowledge_store_location"]):::queued --> x77f3df02d487dcfd(["cob_knowledge_store"]):::queued
    xc19b8d3770409d33["cob_markdown_chunks"]:::queued --> x77f3df02d487dcfd(["cob_knowledge_store"]):::queued
    x1a53107f15848636(["local_gemma_embedding_model"]):::queued --> x77f3df02d487dcfd(["cob_knowledge_store"]):::queued
    x128c5da33d56f2a5(["cob_bundle_location"]):::queued --> x70b7b93046583b3d(["cob_knowledge_updates_log_text"]):::queued
    x24bec14b4ed8638e(["cob_knowledge_updates"]):::queued --> x70b7b93046583b3d(["cob_knowledge_updates_log_text"]):::queued
    x0b188fcdab66ebc1["cob_markdown_text"]:::skipped --> xc19b8d3770409d33["cob_markdown_chunks"]:::queued
    x9163647b1172bde4(["cob_bias_urls"]):::skipped --> xdd7abb1841098ba7["cob_markdown_files"]:::skipped
    x0b188fcdab66ebc1["cob_markdown_text"]:::skipped --> xdd7abb1841098ba7["cob_markdown_files"]:::skipped
    x9163647b1172bde4(["cob_bias_urls"]):::skipped --> x0b188fcdab66ebc1["cob_markdown_text"]:::skipped
    x2cda8c4445b2e2a5["cob_html_downloads"]:::skipped --> x0b188fcdab66ebc1["cob_markdown_text"]:::skipped
    
  end
```

To run the workflow, issue the following command in R from within the
project directory

``` r
targets::tar_make()
```

or issue the following command in Terminal from within the project
directory

``` bash
Rscript -e  "targets::tar_make()"
```

## Authors

Ernest Guevarra - [University of Oxford](https://www.ox.ac.uk) and
[Oxford Global Health Advisory](https://oxgha.org/)

## License

All code in this project is released under a
[GPL-3.0](https://www.gnu.org/licenses/gpl-3.0.en.html#license-text)
license. All written text in this project is released under a
[CC-BY-4.0](https://creativecommons.org/licenses/by/4.0/deed.en)
license. All data is released under a
[CC0](https://creativecommons.org/public-domain/cc0/) license.

## Citation

If you use the code, text, and/or data provided in this repository in
your work/research, please cite both this work and the corresponding
bias reference/s using the suggested appropriate citation and references
provided in
[CITATION.cff](https://github.com/OxfordIHTM/cob/blob/main/CITATION.cff).

## Disclaimer

This project is an independent effort by [Oxford
iHealth](https://oxford-ihtm.io). This project is not recognised by the
Catalogue of Bias Collaboration. Any issues or problems arising from
using the outputs of this project are the responsibility of the authors
and maintainers of this project and should be addressed to them
accordingly and not to the Catalogue of Bias Collaboration.
