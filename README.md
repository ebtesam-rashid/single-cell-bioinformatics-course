# Comprehensive Single-Cell RNA-seq Bioinformatics Course

A practical, research-oriented course on single-cell RNA sequencing analysis using **R and Seurat**. The course covers the principles, methods and practical workflows required to analyse and interpret single-cell RNA-seq data, from initial dataset exploration to advanced biological applications.

The course is designed for students and researchers with a background in biology or biomedical sciences who want to develop practical skills in single-cell bioinformatics. Basic familiarity with R is recommended, but previous experience with single-cell analysis is not required.

Each lesson explains not only how to perform an analysis, but also why it is needed, how the methods work, which parameters influence the results and how the outputs should be evaluated and interpreted. Lessons combine theoretical explanations, practical R code, expected outputs and exercises.

The core course focuses on R and Seurat. Python and Scanpy may be introduced later as an optional extension.

## Before you start

Some background knowledge will help you get the most out of the course:

- **Biology:** Basic understanding of genes, gene expression, cell types and biological samples.
- **Coding:** Basic familiarity with R is recommended. Previous experience with single-cell analysis is not required.
- **Statistics:** Basic concepts such as averages, variation, statistical testing and biological replicates will be useful.
- **Computer:** A computer capable of running R and Seurat is required. Some advanced analyses may require additional memory and computational resources.

The lessons can also be reviewed directly on GitHub. To reproduce the analyses, follow the installation instructions and run the code in the specified order.

## Course structure

The course is divided into two main parts: **Basic Single-Cell RNA-seq Analysis** and **Advanced Single-Cell RNA-seq Analysis**.

### Part I – Basic Single-Cell RNA-seq Analysis

This part introduces the foundations of single-cell RNA-seq analysis and guides students through a complete standard analysis workflow, from exploring a public dataset to identifying cell populations and performing initial differential expression analysis.

| Module | Topic | Main focus |
|---|---|---|
| 1 | Dataset discovery and screening | Finding public datasets, understanding study design, inspecting metadata and assessing dataset suitability. |
| 2 | Single-cell data structures and loading | Understanding count matrices, metadata, sparse matrices and common data formats; importing data into Seurat. |
| 3 | Quality control | Evaluating cell and gene quality, calculating QC metrics and identifying low-quality cells and potential doublets. |
| 4 | Normalization and feature selection | Understanding normalization, variable genes and scaled expression values. |
| 5 | Data integration and batch correction | Understanding technical variation, merging versus integration and evaluating batch correction. |
| 6 | Dimensionality reduction and clustering | PCA, UMAP, neighbour graphs, clustering algorithms and the influence of analytical parameters. |
| 7 | Cell annotation and interpretation | Identifying cell populations using marker genes, differential expression and reference-based annotation. |
| 8 | Differential expression analysis | Comparing gene expression between cell populations or biological conditions and understanding the limitations of cell-level testing. |

### Part II – Advanced Single-Cell RNA-seq Analysis

This part builds on the basic workflow and introduces specialized computational methods for investigating complex biological questions, changes in cellular composition, cell states and interactions between cell populations.

| Module | Topic | Main focus |
|---|---|---|
| 9 | Sample-level differential expression and pseudobulk analysis | Biological replicates, experimental design, pseudobulk aggregation and statistical testing. |
| 10 | Differential abundance analysis | Identifying changes in cell-type composition across biological conditions. |
| 11 | Trajectory and pseudotime analysis | Investigating cellular transitions, differentiation and potential developmental trajectories. |
| 12 | Cell-cell communication | Exploring potential interactions between cell populations using ligand-receptor analysis. |
| 13 | Tumour-specific and genomic applications | Investigating tumour cell populations and inferring large-scale copy-number variation from gene expression. |
| 14 | Functional and pathway analysis | Interpreting gene signatures and identifying enriched biological processes and pathways. |
| 15 | Integrated research project | Combining multiple analytical approaches to investigate a biological research question. |

The curriculum is a working structure and may be refined as lessons and practical analyses are developed. Additional specialized topics may be included as the course expands.

The detailed curriculum and lesson descriptions are provided in [COURSE_OUTLINE.md](COURSE_OUTLINE.md).

### Overview of the course

```mermaid
flowchart TD
    A["Part I: Basic analysis"] --> B["Dataset discovery and screening"]
    B --> C["Data structures and loading"]
    C --> D["Quality control"]
    D --> E["Normalization and feature selection"]
    E --> F["Integration and batch correction"]
    F --> G["Dimensionality reduction and clustering"]
    G --> H["Cell annotation"]
    H --> I["Initial differential expression"]
    I --> J["Part II: Advanced analysis"]
    J --> K["Pseudobulk and sample-level inference"]
    J --> L["Differential abundance"]
    J --> M["Trajectory analysis"]
    J --> N["Cell-cell communication"]
    J --> O["Tumour and genomic applications"]
    J --> P["Functional and pathway analysis"]
    K --> Q["Integrated research project"]
    L --> Q
    M --> Q
    N --> Q
    O --> Q
    P --> Q
```

## Main teaching dataset

The initial practical dataset is **GSE181294**, a published human prostate cancer study combining single-cell RNA sequencing and spatial transcriptomic analyses.

**Reference paper:**

*Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses.*

- [Published paper – Nature Communications](https://www.nature.com/articles/s41467-023-36325-2)
- [GEO dataset – GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)

Four matched tumour–adjacent-normal pairs (PCA17, PCA19, PCA20 and PCA22) are used for the main practical analyses. Five HP-labelled samples (HP0–HP4) are reserved for a student screening exercise.

The dataset provides an opportunity to work with real published data and examine how experimental design, sample metadata, preprocessing and biological variation influence single-cell analyses.

Published datasets and methods will be critically evaluated throughout the course. Particular attention will be given to distinguishing raw sequencing data from processed count matrices and understanding which preprocessing steps can and cannot be reproduced using the publicly available files.

## Getting started

1. Install [R](https://cran.r-project.org/). The supported version will be specified in the course materials.
2. Install the R packages required for each lesson.
3. Download the course repository and open it in RStudio or your preferred R environment.
4. Begin with Module 1 in `modules/01_dataset_discovery_screening/`.
5. Follow the lessons in sequence, reviewing the explanations and running the code.
6. Complete the exercises provided with each module.

Dataset download instructions and scripts are provided in the repository. Large raw data files and intermediate analysis objects are not stored directly in GitHub.

## Important notes

- **Understand the data before analysing it.** Dataset selection, sample metadata, experimental design and preprocessing history are important parts of the analysis.
- **Evaluate analytical decisions.** Quality-control thresholds, normalization methods, integration settings and clustering parameters can influence the results.
- **Distinguish cells from biological replicates.** Patients or donors, rather than individual cells, are the biological replicates for sample-level statistical inference.
- **Interpret results biologically.** Computational outputs should be evaluated using biological knowledge, appropriate markers and statistical evidence.
- **Understand methodological limitations.** Computational predictions and associations should not automatically be interpreted as proof of biological mechanisms.

## Repository organization

The repository is organized by modules, with separate folders for lessons, scripts, exercises and supporting materials. Data and generated results are maintained separately from the teaching materials.

See [STRUCTURE.md](STRUCTURE.md) for details.

