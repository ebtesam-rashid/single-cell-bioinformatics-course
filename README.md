# Comprehensive Single-Cell RNA-seq Bioinformatics Course

A practical, research-oriented course covering single-cell RNA sequencing analysis using **R and Seurat**.

The course is designed to provide a comprehensive understanding of single-cell RNA-seq analysis, from dataset discovery and data structures to quality control, normalization, integration, dimensionality reduction, clustering, cell annotation, differential expression, differential abundance, trajectory analysis, cell-cell communication, and advanced applications.

The core course will focus on R. Python and Scanpy may be introduced later as an optional extension.

## Getting started

1. Install R (the supported version will be specified and tested for the course).
2. Install the packages required for each lesson.
3. Start with `modules/01_dataset_discovery_screening/`.
4. Follow each lesson in sequence, reviewing the explanations and running the code.

## Main teaching dataset

The initial practical dataset is **GSE181294**, from a published study investigating the immune microenvironment of human prostate cancer using single-cell and spatial transcriptomic analyses.

**Study:** Tan et al. (2023), *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*.

- [Published paper – Nature Communications](https://www.nature.com/articles/s41467-023-36325-2)
- [GEO dataset – GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)

The instructor demonstrations will use four matched tumour–adjacent-normal pairs: PCA17, PCA19, PCA20 and PCA22. The five HP-labelled samples (HP0–HP4) will be used for a student screening exercise.

Throughout the course, a distinction will be maintained between published processed count matrices and raw sequencing data. The original study's preprocessing steps will be reviewed, including which steps can and cannot be reproduced using the publicly available data.

## Repository principles

- Raw data will be kept out of Git and downloaded using the provided scripts.
- Generated results and large intermediate objects will be excluded from the repository unless specifically selected as teaching examples.
- Each lesson will explain the biological question, the rationale behind the methods, important parameters, validation approaches and analytical limitations.
- Patients or donors, rather than individual cells, will be treated as biological replicates for sample-level statistical inference.
- Sample-level metadata and data provenance will be preserved throughout the analysis.

## Course structure

See [COURSE_OUTLINE.md](COURSE_OUTLINE.md) for the curriculum and [STRUCTURE.md](STRUCTURE.md) for the repository organization.

## Reference course

The organization and concise lesson format are informed by [Noah Fereydouni's single-cell-course](https://github.com/Noahfereydouni/single-cell-course). The present repository is an independent course, with its own dataset, curriculum, scope and teaching materials.
