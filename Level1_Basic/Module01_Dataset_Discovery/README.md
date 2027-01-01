# Module 01 — Dataset Discovery, Screening and Sample-Level Analysis

## Module objectives

This module introduces the first stage of a single-cell RNA-seq analysis workflow: identifying a suitable public dataset, understanding its study design and data structure, selecting samples for analysis, and preparing the expression data.

The practical uses the prostate cancer single-cell RNA-seq dataset **GSE181294**. The main analysis focuses on four patients for whom both tumour and adjacent-normal samples are available:

- PCA17
- PCA19
- PCA20
- PCA22

This produces eight samples representing four matched tumour–adjacent-normal pairs.

By the end of this module, students should be able to:

1. Identify and retrieve a public single-cell RNA-seq dataset.
2. Understand the difference between expression data and cell annotation metadata.
3. Examine the study design and identify suitable samples.
4. Select matched tumour–adjacent-normal samples.
5. Inspect sample-specific expression matrices.
6. Combine multiple sample matrices while preserving their sparse structure.
7. Prepare cell-level metadata for downstream analysis.

---

## 1. Dataset overview

### 1.1 Study background

The dataset comes from the study:

Hirz T. et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*. Nature Communications, 14, 663.

The following resources provide access to the study and its data:

- **Research paper:** [Dissecting the immune suppressive human prostate tumor microenvironment](https://www.nature.com/articles/s41467-023-36325-2)
- **GEO accession:** [GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)
- **Authors' GitHub repository:** [ProstateCancerAnalysis](https://github.com/shenglinmei/ProstateCancerAnalysis)

Dataset information:

- GEO accession: GSE181294
- Organism: *Homo sapiens*
- Technology: 10x Genomics single-cell RNA sequencing
- Tissue: Human prostate tissue

The study includes prostate tumour samples, matched adjacent-normal tissues and five Normal samples labelled HP0–HP4.

### 1.2 Study design and sample selection

| Patient | Adjacent-normal sample | Tumour sample |
|---|---|---|
| PCA17 | SCG-PCA17-N-LG | SCG-PCA17-T-LG |
| PCA19 | SCG-PCA19-N-HG | SCG-PCA19-T-HG |
| PCA20 | SCG-PCA20-N-LG | SCG-PCA20-T-LG |
| PCA22 | SCG-PCA22-N-HG | SCG-PCA22-T-HG |

**Why use matched samples?**

Tumour and adjacent-normal samples from the same patient provide a paired study design. This allows comparisons within the same patient, reducing some of the variation associated with differences between individuals.

The four patients represent four biological pairs, not eight independent patients.

The HP-labelled samples will be investigated separately in a student task. They should not automatically be considered equivalent to untreated healthy controls.

---

## 2. Obtain and prepare the dataset

### 2.1 Understand the available data files

Two data resources are relevant to this practical:

| File | Description | Purpose |
|---|---|---|
| `counts.scRNAseq2.rds` | RDS file containing a named list of sample-specific sparse expression matrices | Source of gene-expression counts |
| `GSE181294_scRNAseq.ano.csv.gz` | Cell annotation table from GEO | Provides cell identifiers, annotated cell types and sample information |

The expression data and annotation data serve different purposes.

The RDS file contains gene-expression matrices. Each matrix represents one sample, with genes as rows and cells as columns.

The annotation file contains information about individual cells and their assigned cell types. It is not an expression matrix.

### 2.2 Download the data

Start by opening the [research paper](https://www.nature.com/articles/s41467-023-36325-2) and reviewing its supplementary information and data availability section.

The authors provide their analysis resources through the associated [GitHub repository](https://github.com/shenglinmei/ProstateCancerAnalysis).

Follow these steps:

1. Open the GitHub repository.
2. Explore the repository files and locate `counts.scRNAseq2.rds`.
3. Download the RDS file and save it in the project's `data/raw/` directory.
4. Open the [GEO record for GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294).
5. Locate the supplementary files and download `GSE181294_scRNAseq.ano.csv.gz`.
6. Save the annotation file in the same `data/raw/` directory.

**Important:** The complete `GSE181294_RAW.tar` archive is not required for this practical. We use the authors' RDS file as the expression-data source instead of downloading and extracting the complete archive.

### 2.3 Create the project directories

Run the following code from the repository root.

```r
# Install packages if they are not already available
required_packages <- c(
  "tidyverse",
  "Matrix",
  "Seurat"
)

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg)
  }
}

suppressPackageStartupMessages({
  library(tidyverse)
  library(Matrix)
})

# Project directories
data_dir <- "data"
raw_dir <- file.path(data_dir, "raw")
processed_dir <- file.path(data_dir, "processed")

table_dir <- file.path("results", "tables")
figure_dir <- file.path("results", "figures")

dir.create(raw_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(processed_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(table_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(figure_dir, recursive = TRUE, showWarnings = FALSE)
```

**Why organize the directories?**

Separating original data, processed data, tables and figures makes the analysis easier to reproduce. Original downloaded files should remain unchanged. Derived files should be saved separately.

The expected directory structure is:

```text
data/
├── raw/
│   ├── counts.scRNAseq2.rds
│   └── GSE181294_scRNAseq.ano.csv.gz
└── processed/
```

### 2.4 Load and inspect the expression data

Read the RDS file into R:

```r
rds_file <- file.path(
  raw_dir,
  "counts.scRNAseq2.rds"
)

obj <- readRDS(rds_file)
```

Inspect the object:

```r
class(obj)
length(obj)
names(obj)

str(obj, max.level = 1)
```

The object is a named list containing individual sample matrices. Each matrix is stored as a `dgCMatrix`, a compressed sparse matrix provided by the **Matrix** package.

Sparse matrices are particularly useful for single-cell RNA-seq data because most gene–cell combinations have zero counts. Storing only non-zero values reduces memory requirements.

### 2.5 Select the matched samples

For this practical, we will use the eight samples from PCA17, PCA19, PCA20 and PCA22.

```r
selected_samples <- c(
  "SCG-PCA17-N-LG",
  "SCG-PCA17-T-LG",
  "SCG-PCA19-N-HG",
  "SCG-PCA19-T-HG",
  "SCG-PCA20-N-LG",
  "SCG-PCA20-T-LG",
  "SCG-PCA22-N-HG",
  "SCG-PCA22-T-HG"
)
```

Check that all selected samples are available:

```r
selected_samples %in% names(obj)
```

All eight results should be `TRUE`.

### 2.6 Inspect the sample matrices

Before combining the matrices, examine their dimensions.

```r
sample_dimensions <- do.call(
  rbind,
  lapply(selected_samples, function(s) {

    m <- obj[[s]]

    data.frame(
      Sample = s,
      Genes = nrow(m),
      Cells = ncol(m)
    )
  })
)

print(sample_dimensions)
```

Each matrix should contain 32,725 features. The number of cells varies between samples.

Next, check whether all matrices contain the same gene identifiers in the same order.

```r
reference_genes <- rownames(obj[[selected_samples[1]]])

gene_check <- sapply(selected_samples, function(s) {
  identical(
    reference_genes,
    rownames(obj[[s]])
  )
})

print(gene_check)
```

All eight results should be `TRUE`.

This check is important because combining matrices by columns assumes that the rows represent the same features in the same order.

### 2.7 Combine the selected expression matrices

Once the sample dimensions and gene identifiers have been checked, combine the eight matrices by columns.

```r
sample_matrices <- obj[selected_samples]

combined_counts <- do.call(
  cbind,
  sample_matrices
)

dim(combined_counts)
```

The expected dimensions are:

- 32,725 features
- 50,242 cells

The resulting object remains a sparse matrix. Do not convert it into a dense matrix or an Excel spreadsheet.

### 2.8 Prepare cell-level metadata

Each column in `combined_counts` represents one cell. We need a metadata table that identifies the sample of origin for every cell.

```r
cell_metadata <- data.frame(
  Cell = colnames(combined_counts),
  Sample = rep(
    selected_samples,
    times = sapply(sample_matrices, ncol)
  )
)

head(cell_metadata)
```

The `Sample` column is assigned using the order of the selected matrices and their respective cell counts. This avoids relying on text parsing of cell barcodes.

We will use this metadata in the subsequent sample-level analysis and when preparing the data for Seurat.

### 2.9 Save the prepared data

Save the combined expression matrix and its metadata separately.

```r
saveRDS(
  combined_counts,
  file.path(processed_dir, "combined_counts.rds")
)

saveRDS(
  cell_metadata,
  file.path(processed_dir, "cell_metadata.rds")
)
```

Keeping the expression matrix in sparse format preserves memory efficiency and allows it to be reused in subsequent modules.
