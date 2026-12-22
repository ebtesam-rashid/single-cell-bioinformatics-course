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

- **Level 1 – Basic Single-Cell RNA-seq Analysis:** Covers the foundations and standard workflow, from dataset exploration and quality control to clustering and cell annotation.
- **Level 2 – Advanced Single-Cell RNA-seq Analysis:** Introduces specialized methods for investigating gene expression, cellular composition, cell states, cellular interactions and complex biological questions.

### Course workflow overview

The diagram illustrates the progression through the course. Level 1 follows the foundational analysis workflow. After completing it, students can explore the advanced analytical topics in Level 2 and apply relevant methods in the integrated research project.

```mermaid
flowchart TB

    subgraph L1["LEVEL 1  |  BASIC SINGLE-CELL RNA-seq"]
        direction LR
        A["01<br/>Dataset discovery,<br/>screening & loading"]
        B["02<br/>Quality control"]
        C["03<br/>Normalization &<br/>feature selection"]
        D["04<br/>Integration &<br/>batch correction"]
        E["05<br/>Dimensionality reduction<br/>& clustering"]
        F["06<br/>Cell annotation &<br/>interpretation"]

        A --> B --> C --> D --> E --> F
    end

    subgraph L2["LEVEL 2  |  ADVANCED ANALYSIS"]
        direction LR
        G["07<br/>Differential<br/>expression"]
        H["08<br/>Pseudobulk<br/>analysis"]
        I["09<br/>Differential<br/>abundance"]
        J["10<br/>Trajectory &<br/>pseudotime"]
        K["11<br/>Cell-cell<br/>communication"]
        M["12<br/>Tumour & genomic<br/>applications"]
        P["13<br/>Functional & pathway<br/>analysis"]
    end

    F --> G
    F --> H
    F --> I
    F --> J
    F --> K
    F --> M
    F --> P

    G --> N
    H --> N
    I --> N
    J --> N
    K --> N
    M --> N
    P --> N

    N["14  |  FINAL&nbsp;RESEARCH&nbsp;PROJECT"]

    classDef basic fill:#172F55,stroke:#4B8FE8,stroke-width:1.5px,color:#FFFFFF
    classDef advanced fill:#30234F,stroke:#A78BFA,stroke-width:1.5px,color:#FFFFFF
    classDef project fill:#166534,stroke:#86EFAC,stroke-width:2.5px,color:#FFFFFF

    class A,B,C,D,E,F basic
    class G,H,I,J,K,M,P advanced
    class N project

    style L1 fill:#0B1424,stroke:#3978C8,stroke-width:2px,color:#93C5FD
    style L2 fill:#0B1424,stroke:#8B5CF6,stroke-width:2px,color:#C4B5FD

    linkStyle default stroke:#64748B,stroke-width:1.5px
```

The advanced topics are shown as branches because they represent different analytical approaches. They do not necessarily need to be performed in one fixed sequence or all applied to every research question.

### Level 1 – Basic Single-Cell RNA-seq Analysis

This level introduces the foundations of single-cell RNA-seq analysis and guides students through a complete standard workflow.

| Module | Topic | Main focus | Module README | Tasks README |
|---|---|---|---|---|
| 1 | Dataset discovery, screening and loading | Finding public datasets, understanding study design, inspecting metadata, assessing dataset suitability, understanding count matrices and data formats, and importing data into Seurat. | [README](Level1_Basic/Module01_Dataset_Discovery/README.md) | [Tasks](Level1_Basic/Module01_Dataset_Discovery/tasks/README.md) ([HP Task](Level1_Basic/Module01_Dataset_Discovery/tasks/healthy_samples_task/README.md)) |
| 2 | Quality control | Evaluating cell and gene quality, calculating QC metrics and identifying low-quality cells and potential doublets. | [README](Level1_Basic/Module02_Quality_Control/README.md) | [Tasks](Level1_Basic/Module02_Quality_Control/tasks/README.md) |
| 3 | Normalization and feature selection | Understanding normalization, variable genes and scaled expression values. | [README](Level1_Basic/Module03_Normalization_Feature_Selection/README.md) | [Tasks](Level1_Basic/Module03_Normalization_Feature_Selection/tasks/README.md) |
| 4 | Data integration and batch correction | Understanding technical variation, merging versus integration and evaluating batch correction. | [README](Level1_Basic/Module04_Integration_Batch_Correction/README.md) | [Tasks](Level1_Basic/Module04_Integration_Batch_Correction/tasks/README.md) |
| 5 | Dimensionality reduction and clustering | PCA, UMAP, neighbour graphs, clustering algorithms and the influence of analytical parameters. | [README](Level1_Basic/Module05_Dimensionality_Reduction_Clustering/README.md) | [Tasks](Level1_Basic/Module05_Dimensionality_Reduction_Clustering/tasks/README.md) |
| 6 | Cell annotation and interpretation | Identifying cell populations using marker genes, cluster marker analysis and reference-based annotation. | [README](Level1_Basic/Module06_Cell_Annotation_Interpretation/README.md) | [Tasks](Level1_Basic/Module06_Cell_Annotation_Interpretation/tasks/README.md) |

### Level 2 – Advanced Single-Cell RNA-seq Analysis

This level builds on the basic workflow and introduces specialized computational methods for investigating more complex biological questions.

| Module | Topic | Main focus | Module README | Tasks README |
|---|---|---|---|---|
| 7 | Differential expression analysis | Comparing gene expression between cell populations and biological conditions, including statistical considerations and biological replicates. | [README](Level2_Advanced/Module07_Differential_Expression/README.md) | [Tasks](Level2_Advanced/Module07_Differential_Expression/tasks/README.md) |
| 8 | Pseudobulk analysis | Sample-level differential expression, pseudobulk aggregation and statistical modelling. | [README](Level2_Advanced/Module08_Pseudobulk_Analysis/README.md) | [Tasks](Level2_Advanced/Module08_Pseudobulk_Analysis/tasks/README.md) |
| 9 | Differential abundance analysis | Identifying changes in cell-type composition across biological conditions. | [README](Level2_Advanced/Module09_Differential_Abundance/README.md) | [Tasks](Level2_Advanced/Module09_Differential_Abundance/tasks/README.md) |
| 10 | Trajectory and pseudotime analysis | Investigating cellular transitions, differentiation and potential developmental trajectories. | [README](Level2_Advanced/Module10_Trajectory_Pseudotime/README.md) | [Tasks](Level2_Advanced/Module10_Trajectory_Pseudotime/tasks/README.md) |
| 11 | Cell-cell communication | Exploring potential interactions between cell populations using ligand-receptor analysis. | [README](Level2_Advanced/Module11_Cell_Cell_Communication/README.md) | [Tasks](Level2_Advanced/Module11_Cell_Cell_Communication/tasks/README.md) |
| 12 | Tumour-specific and genomic applications | Investigating tumour cell populations and inferring large-scale copy-number variation from gene expression. | [README](Level2_Advanced/Module12_Tumour_Genomic_Applications/README.md) | [Tasks](Level2_Advanced/Module12_Tumour_Genomic_Applications/tasks/README.md) |
| 13 | Functional and pathway analysis | Interpreting gene signatures and identifying enriched biological processes and pathways. | [README](Level2_Advanced/Module13_Functional_Pathway_Analysis/README.md) | [Tasks](Level2_Advanced/Module13_Functional_Pathway_Analysis/tasks/README.md) |
| 14 | Integrated research project | Combining multiple analytical approaches to investigate a biological research question. | [README](Final_Research_Project/README.md) | [Tasks](Final_Research_Project/tasks/README.md) |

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

Published datasets and methods will be critically evaluated throughout the course. Particular attention will be given to distinguishing raw sequencing data from processed count matrices and understanding which preprocessing steps can and cannot be reproduced using publicly available files.

## Getting started

1. Install [R](https://cran.r-project.org/). The supported version will be specified in the course materials.
2. Install the R packages required for each lesson.
3. Download the course repository and open it in RStudio or your preferred R environment.
4. Begin with Module 1 in [Level1_Basic/Module01_Dataset_Discovery/README.md](Level1_Basic/Module01_Dataset_Discovery/README.md).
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
