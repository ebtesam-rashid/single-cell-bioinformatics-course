# Module 01 — Dataset Discovery, Screening and Sample-Level Analysis

## 1. Overview

In this module, we will work with a publicly available single-cell RNA-sequencing (scRNA-seq) dataset from human prostate cancer tissue.

The dataset comes from the study:

**Hirz T. et al. (2023).** *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses.* Nature Communications, 14, 663.

The study investigates the cellular composition and immune microenvironment of prostate cancer using single-cell and spatial transcriptomic approaches.

### Study resources

Before starting, familiarize yourself with the following resources:

- **Research paper:** [Read the paper](https://www.nature.com/articles/s41467-023-36325-2)
- **GEO record:** [GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)
- **Authors' GitHub repository:** [ProstateCancerAnalysis](https://github.com/shenglinmei/ProstateCancerAnalysis)

Review the paper's *Data availability* and *Code availability* sections to understand where the authors deposited the datasets and analysis resources.

## 2. Project organization

Before downloading the data, create the following folder structure on your computer:

```text
Module01_Dataset_Discovery/
│
├── data/
│   ├── raw/
│   └── normalized/
│
├── scripts/
│
└── results/
    ├── figures/
    └── tables/
```

Use the directories as follows:

- **data/raw/** — Raw count matrices and cell annotation files.
- **data/normalized/** — Normalized count matrices provided by the authors.
- **scripts/** — R scripts developed during the practical.
- **results/figures/** — Figures generated during the analysis.
- **results/tables/** — Summary tables and other tabular outputs.

Keep the original downloaded files unchanged.

## 3. Download and organize the data

The authors provide three datasets required for this practical:

1. **Raw scRNA-seq count matrices:** [Download](https://drive.google.com/file/d/1Fripgmxtww-QgcwmCQOKpf2lOwrPgKyS/view?usp=sharing)
2. **Normalized scRNA-seq count matrices:** [Download](https://drive.google.com/file/d/1ZN0PehyEPQDqx2fF0XuqQLwFazBXy2nG/view?usp=sharing)
3. **Cell annotations:** [Download](https://drive.google.com/file/d/1kJw4UavRdWU0d_fEpuY0TovXwPVZx4t4/view?usp=sharing)

Download all three datasets and organize them as follows:

- Save the raw count matrices and cell annotations in `data/raw/`.
- Save the normalized count matrices in `data/normalized/`.

**Why do we need both raw and normalized data?**

During this practical, we will perform our own normalization starting from the raw count matrices. The normalized data provided by the authors will be retained for comparison. This will allow us to examine how our normalization results compare with the authors' processed data.

The complete `GSE181294_RAW.tar` archive from GEO is not required for this practical.

## 4. Inspect and screen the expression data

Before starting the downstream analysis, we need to understand the structure of the downloaded expression data and identify the samples that will be included in our practical.

### 4.1 Set the project directory

Open RStudio and set the working directory to the `Module01_Dataset_Discovery` folder on your computer.

You can do this through:

**Session → Set Working Directory → Choose Directory**

Select the project folder you created earlier.

Check that R is using the correct directory:

```r
getwd()
```

You can also inspect its contents:

```r
list.files()
```

The output should include the `data`, `scripts`, and `results` directories.

### 4.2 Load the raw count matrices

The authors provide the expression data in an RDS file named `counts.scRNAseq2.rds`.

Use `readRDS()` to load the file:

```r
rds_file <- file.path("data", "raw", "counts.scRNAseq2.rds")

obj <- readRDS(rds_file)
```

First, inspect the object:

```r
class(obj)
typeof(obj)
dim(obj)
length(obj)
```

Then examine its internal structure:

```r
str(obj, max.level = 2)
```

The object is a named list containing separate expression matrices for individual samples. Each matrix is stored as a sparse `dgCMatrix` object.

This structure is useful because we can inspect and select individual samples without loading all expression values into a dense matrix.

### 4.3 Identify the available samples

List the sample names:

```r
names(obj)
```

The dataset contains 38 sample matrices, including prostate cancer samples and the HP samples.

For the main practical, we will focus on four matched patient pairs, each containing an adjacent normal and a tumour sample.

The selected samples are:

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

All eight values should return `TRUE`.

### 4.4 Screen sample dimensions

Before combining the matrices, inspect the number of genes and cells in each sample.

```r
sample_dimensions <- do.call(rbind, lapply(selected_samples, function(s) {
  m <- obj[[s]]

  data.frame(
    Sample = s,
    Genes = nrow(m),
    Cells = ncol(m)
  )
}))

sample_dimensions
```

The expected dimensions are:

| Sample | Genes | Cells |
|---|---:|---:|
| SCG-PCA17-N-LG | 32,725 | 5,326 |
| SCG-PCA17-T-LG | 32,725 | 6,112 |
| SCG-PCA19-N-HG | 32,725 | 7,340 |
| SCG-PCA19-T-HG | 32,725 | 4,010 |
| SCG-PCA20-N-LG | 32,725 | 7,796 |
| SCG-PCA20-T-LG | 32,725 | 6,105 |
| SCG-PCA22-N-HG | 32,725 | 5,657 |
| SCG-PCA22-T-HG | 32,725 | 7,896 |

Together, these eight samples contain **50,242 cells** and **32,725 gene features**.

### 4.5 Check gene identifiers and their order

Before combining expression matrices, we need to make sure that all samples contain the same genes in the same order. Otherwise, combining them by columns could incorrectly align expression values with gene identifiers.

Use the first selected sample as a reference:

```r
reference_genes <- rownames(obj[[selected_samples[1]]])

gene_check <- sapply(selected_samples, function(s) {
  identical(reference_genes, rownames(obj[[s]]))
})

gene_check
```

All eight samples should return `TRUE`.

This confirms that the matrices have matching gene identifiers in the same order and can be combined by columns.
