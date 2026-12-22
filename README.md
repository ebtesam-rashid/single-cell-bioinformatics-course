# Comprehensive Single-Cell RNA-seq Bioinformatics Course

A practical, research-oriented course on single-cell RNA sequencing analysis using **R and Seurat**. The course covers the principles, methods and practical workflows required to analyse and interpret single-cell RNA-seq data, from exploring public datasets to investigating complex biological questions.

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

The course is organized into two progressive levels:

- **Level 1 – Basic Single-Cell RNA-seq Analysis:** Covers the foundations and complete standard workflow, from dataset exploration and quality control to clustering and cell annotation.
- **Level 2 – Advanced Single-Cell RNA-seq Analysis:** Builds on these foundations and introduces specialized methods for investigating gene expression, cellular composition, cell states, cellular interactions and complex biological questions.

### Course overview

```mermaid
flowchart TB
    subgraph L1["LEVEL 1 — BASIC SINGLE-CELL RNA-seq ANALYSIS"]
        direction LR
        A["1. Dataset discovery,<br/>screening and loading"] --> B["2. Quality control"]
        B --> C["3. Normalization and<br/>feature selection"]
        C --> D["4. Integration and<br/>batch correction"]
        D --> E["5. Dimensionality reduction<br/>and clustering"]
        E --> F["6. Cell annotation<br/>and interpretation"]
    end

    L1 --> L2

    subgraph L2["LEVEL 2 — ADVANCED SINGLE-CELL RNA-seq ANALYSIS"]
        direction LR
        G["7. Differential<br/>expression"]
        H["8. Pseudobulk<br/>analysis"]
        I["9. Differential<br/>abundance"]
        J["10. Trajectory and<br/>pseudotime"]
        K["11. Cell-cell<br/>communication"]
        M["12. Tumour and genomic<br/>applications"]
        P["13. Functional and<br/>pathway analysis"]
    end

    G --> N["14. Integrated Research Project"]
    H --> N
    I --> N
    J --> N
    K --> N
    M --> N
    P --> N

    style L1 fill:#FFFFFF,stroke:#2563EB,stroke-width:2px,color:#2563EB
    style L2 fill:#FFFFFF,stroke:#7C3AED,stroke-width:2px,color:#7C3AED

    style A fill:#FFFFFF,stroke:#2563EB,color:#2563EB
    style B fill:#FFFFFF,stroke:#2563EB,color:#2563EB
    style C fill:#FFFFFF,stroke:#2563EB,color:#2563EB
    style D fill:#FFFFFF,stroke:#2563EB,color:#2563EB
    style E fill:#FFFFFF,stroke:#2563EB,color:#2563EB
    style F fill:#FFFFFF,stroke:#2563EB,color:#2563EB

    style G fill:#FFFFFF,stroke:#7C3AED,color:#7C3AED
    style H fill:#FFFFFF,stroke:#7C3AED,color:#7C3AED
    style I fill:#FFFFFF,stroke:#7C3AED,color:#7C3AED
    style J fill:#FFFFFF,stroke:#7C3AED,color:#7C3AED
    style K fill:#FFFFFF,stroke:#7C3AED,color:#7C3AED
    style M fill:#FFFFFF,stroke:#7C3AED,color:#7C3AED
    style P fill:#FFFFFF,stroke:#7C3AED,color:#7C3AED
    style N fill:#FFFFFF,stroke:#6D28D9,stroke-width:2px,color:#6D28D9
```

### Level 1 – Basic Single-Cell RNA-seq Analysis

This level introduces the foundations of single-cell RNA-seq analysis and guides students through a complete standard workflow.

| Module | Topic | Main focus |
|---|---|---|
| 1 | Dataset discovery, screening and loading | Finding public datasets, understanding study design, inspecting metadata, assessing dataset suitability, understanding count matrices and data formats, and importing data into Seurat. |
| 2 | Quality control | Evaluating cell and gene quality, calculating QC metrics and identifying low-quality cells and potential doublets. |
| 3 | Normalization and feature selection | Understanding normalization, variable genes and scaled expression values. |
| 4 | Data integration and batch correction | Understanding technical variation, merging versus integration and evaluating batch correction. |
| 5 | Dimensionality reduction and clustering | PCA, UMAP, neighbour graphs, clustering algorithms and the influence of analytical parameters. |
| 6 | Cell annotation and interpretation | Identifying cell populations using marker genes, differential expression and reference-based annotation. |

### Level 2 – Advanced Single-Cell RNA-seq Analysis

This level builds on the basic workflow and introduces specialized computational methods for investigating more complex biological questions.

| Module | Topic | Main focus |
|---|---|---|
| 7 | Differential expression analysis | Comparing gene expression between cell populations and biological conditions, including statistical considerations and biological replicates. |
| 8 | Pseudobulk analysis | Sample-level differential expression, pseudobulk aggregation and statistical modelling. |
| 9 | Differential abundance analysis | Identifying changes in cell-type composition across biological conditions. |
| 10 | Trajectory and pseudotime analysis | Investigating cellular transitions, differentiation and potential developmental trajectories. |
| 11 | Cell-cell communication | Exploring potential interactions between cell populations using ligand-receptor analysis. |
| 12 | Tumour-specific and genomic applications | Investigating tumour cell populations and inferring large-scale copy-number variation from gene expression. |
| 13 | Functional and pathway analysis | Interpreting gene signatures and identifying enriched biological processes and pathways. |
| 14 | Integrated research project | Combining multiple analytical approaches to investigate a biological research question. |

The curriculum is a working structure and may be refined as lessons and practical analyses are developed. Additional specialized topics may be introduced as the course expands.

The detailed curriculum and lesson descriptions are provided in [COURSE_OUTLINE.md](COURSE_OUTLINE.md).

## Main teaching dataset

The initial practical dataset is **GSE181294**, a published human prostate cancer study combining single-cell RNA sequencing and spatial transcriptomic analyses.

**Reference paper:**

Hirz T. et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*. Nature Communications, 14, 663.

- [Published paper – Nature Communications](https://www.nature.com/articles/s41467-023-36325-2)
- [Public dataset – GEO GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)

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

## Reference course

The organization and concise lesson presentation are informed by [Noah Fereydouni's single-cell-course](https://github.com/Noahfereydouni/single-cell-course). This course is independently developed, with a different dataset, curriculum, scope and teaching materials.
