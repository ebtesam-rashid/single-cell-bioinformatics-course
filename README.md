# Comprehensive Single-Cell RNA-seq Bioinformatics Course

A practical, research-oriented course on single-cell RNA sequencing analysis using **R and Seurat**.

The course covers the single-cell RNA-seq analysis workflow, from dataset discovery and data structures to quality control, normalization, integration, dimensionality reduction, clustering, cell annotation, differential expression, differential abundance, trajectory analysis, cell-cell communication and advanced applications.

The core course focuses on R. Python and Scanpy may be introduced later as an optional extension.

## Course structure

The course is organized into modules covering the major stages of single-cell RNA-seq analysis. Each module contains lessons combining theoretical explanations with practical R exercises.

Lessons are designed to be followed sequentially, with each building on concepts and skills introduced in previous modules. The aim is to develop both practical analytical skills and an understanding of the biological questions, computational methods and statistical principles underlying each step.

The detailed curriculum and module descriptions are provided in [COURSE_OUTLINE.md](COURSE_OUTLINE.md). The repository organization is described in [STRUCTURE.md](STRUCTURE.md).

## Main teaching dataset

The initial practical dataset is **GSE181294**, from a published study investigating the immune microenvironment of human prostate cancer using single-cell and spatial transcriptomic analyses.

**Reference paper:**

Hirz et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses.*

- [Published paper – Nature Communications](https://www.nature.com/articles/s41467-023-36325-2)
- [GEO dataset – GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)

Four matched tumour–adjacent-normal pairs (PCA17, PCA19, PCA20 and PCA22) are used for the main practical analyses. The five HP-labelled samples (HP0–HP4) are reserved for a student screening exercise.

Throughout the course, published data-processing methods will be examined critically. Particular attention will be given to distinguishing processed count matrices from raw sequencing data and understanding which preprocessing steps can and cannot be reproduced using the publicly available files.

## Getting started

1. Install R (the supported version will be specified in the course materials).
2. Install the packages required for each lesson.
3. Start with `modules/01_dataset_discovery_screening/`.
4. Follow each lesson in sequence, read the explanations and run the code.
5. Complete the exercises provided at the end of each lesson.

## Repository principles

- Raw data are kept out of Git and downloaded using the provided scripts.
- Generated results and large intermediate objects are excluded from the repository unless specifically selected as teaching examples.
- Each lesson explains the biological question, the rationale behind the methods, important parameters, validation approaches and analytical limitations.
- Patients or donors, rather than individual cells, are treated as biological replicates for sample-level statistical inference.
- Sample-level metadata and data provenance are preserved throughout the analysis.

