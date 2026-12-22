# Comprehensive Single-Cell RNA-seq Bioinformatics Course

A practical, research-oriented course in single-cell RNA sequencing using **R and Seurat**.

The course develops from dataset discovery and data structures through quality control, normalization, integration, dimensionality reduction, clustering, annotation, differential expression, differential abundance, trajectory analysis, cell-cell communication and advanced applications.

Python/Scanpy may be added later as an optional extension. The core course does not require Python.

## Getting started

1. Install R (the course will specify and test a supported version).
2. Install the packages listed in the lesson you are running.
3. Start with `modules/01_dataset_discovery_screening/`.
4. Read each lesson and run the code in order.

## Main teaching dataset

The initial practical dataset is GSE181294, a published human prostate cancer single-cell RNA-seq study. The instructor demonstration uses four matched tumour–adjacent-normal pairs (PCA17, PCA19, PCA20 and PCA22). The five HP-labelled samples (HP0–HP4) are reserved for a student screening exercise.

The course will distinguish published processed count matrices from raw sequencing data and will document which original preprocessing steps can and cannot be reproduced.

## Repository principles

- Keep raw data out of Git; download it using the provided scripts.
- Keep generated results and large intermediate objects out of Git unless explicitly selected as teaching examples.
- Every lesson explains the biological question, method rationale, important parameters, validation and limitations.
- Treat patients/donors—not individual cells—as biological replicates for sample-level inference.
- Preserve sample-level metadata and provenance throughout the analysis.

## Course structure

See [COURSE_OUTLINE.md](COURSE_OUTLINE.md) and [STRUCTURE.md](STRUCTURE.md).

## Reference course

The organization and concise lesson presentation are informed by [Noah Fereydouni's single-cell-course](https://github.com/Noahfereydouni/single-cell-course). This repository is an independent course with a different dataset, scope, curriculum and teaching materials.
