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

### 4.6 Combine the selected expression matrices

Now that we have confirmed that the selected matrices contain the same genes in the same order, we can combine them into one expression matrix.

First, extract the selected sample matrices:

```r
sample_matrices <- obj[selected_samples]
```

Combine them using `cbind()`:

```r
combined_counts <- do.call(cbind, sample_matrices)
```

Check the dimensions:

```r
dim(combined_counts)
```

The expected result is:

```text
[1] 32725 50242
```

This combined matrix contains 32,725 gene features across 50,242 cells from the eight selected samples.

**Why use `cbind()`?**

Each sample matrix has genes in rows and cells in columns. Since the gene identifiers and their order are consistent, we can combine the matrices column-wise to create one expression matrix containing all selected cells.

The matrices are sparse, so combining them this way preserves their sparse representation and avoids unnecessarily converting them into a large dense matrix.

### 4.7 Prepare cell-level metadata

An expression matrix contains gene expression values, but we also need to know which sample each cell belongs to.

We can create a metadata table using the cell names and the sample information.

```r
cell_metadata <- data.frame(
  Cell = colnames(combined_counts),
  Sample = rep(selected_samples, times = sapply(sample_matrices, ncol))
)
```

Inspect the metadata:

```r
head(cell_metadata)
dim(cell_metadata)
```

Check the number of cells assigned to each sample:

```r
table(cell_metadata$Sample)
```

The cell counts should agree with the sample dimensions calculated earlier.

We can also extract additional information from the sample identifiers:

```r
cell_metadata$Patient <- sub("-.*", "", cell_metadata$Sample)

cell_metadata$Tissue <- ifelse(
  grepl("-T-", cell_metadata$Sample),
  "Tumour",
  "Adjacent normal"
)

cell_metadata$Grade <- sub(".*-", "", cell_metadata$Sample)
```

Inspect the result:

```r
head(cell_metadata)
```

These fields are derived from the sample identifiers. They are useful for organizing the dataset, but should not be treated as independent clinical annotations. In particular, the grade indicated in a sample identifier should not be interpreted as a grade assigned to the adjacent normal tissue.

### 4.8 Inspect the cell annotation data

Next, we will examine the cell annotation file provided by the authors.

Load the annotation table:

```r
annotation_file <- file.path(
  "data", "raw", "GSE181294_scRNAseq.ano.csv.gz"
)

annotation <- read.csv(
  gzfile(annotation_file),
  check.names = FALSE
)
```

Inspect its dimensions and structure:

```r
dim(annotation)
names(annotation)
head(annotation)
str(annotation)
```

The annotation table contains cell-level information, including cell identifiers, annotated cell types, and sample identifiers.

Unlike the expression matrix, this file does not contain gene expression values. It provides labels that allow us to examine the cellular composition of the samples.

Check the available samples:

```r
unique(annotation$sample)
```

Check the annotated cell types:

```r
sort(unique(annotation$cells))
```

Also inspect the distribution of annotations:

```r
table(annotation$cells)
```

### 4.9 Match annotations to the selected expression data

Before using the annotations, we need to establish which annotated cells belong to our eight selected samples and whether their cell identifiers match those in the expression matrix.

First, retain annotations from the selected samples:

```r
selected_annotation <- annotation[
  annotation$sample %in% selected_samples,
]
```

Check the number of annotated cells in each selected sample:

```r
table(selected_annotation$sample)
```

Now compare the cell identifiers in the annotation table with the cell names in the combined expression matrix.

The first column of the annotation table contains the cell identifiers. Inspect its name and values before using it:

```r
names(annotation)
head(annotation[[1]])
```

If the first column contains the cell identifiers, create a comparison:

```r
annotation_cells <- selected_annotation[[1]]

sum(annotation_cells %in% colnames(combined_counts))
```

This tells us how many annotated cells can be matched to the expression matrix.

We should also check whether there are duplicated cell identifiers:

```r
sum(duplicated(annotation_cells))
sum(duplicated(colnames(combined_counts)))
```

**Important:** Cell identifiers must match exactly. Do not modify or remove sample prefixes simply to force a match. If the identifiers do not match, inspect their formats first and determine whether they refer to the same cells.

Once the identifiers have been verified, we can use the annotations for sample-level analysis.

### 4.10 Examine cell-type composition across samples

One of the first biological questions we can explore is whether the annotated cell populations differ in their representation across the selected samples.

Start by calculating the number of cells assigned to each cell type in each sample:

```r
cell_counts <- as.data.frame(
  table(
    Sample = selected_annotation$sample,
    Cell_Type = selected_annotation$cells
  )
)

head(cell_counts)
```

Calculate the total number of annotated cells in each sample:

```r
sample_totals <- aggregate(
  Freq ~ Sample,
  data = cell_counts,
  FUN = sum
)

names(sample_totals)[2] <- "Total_Cells"
```

Calculate the percentage of each cell type within its sample:

```r
cell_counts <- merge(
  cell_counts,
  sample_totals,
  by = "Sample"
)

cell_counts$Percentage <- (
  cell_counts$Freq / cell_counts$Total_Cells
) * 100
```

Inspect the resulting table:

```r
head(cell_counts)
```

This table provides the number and percentage of annotated cells belonging to each cell type in each sample.

Save the table:

```r
write.csv(
  cell_counts,
  file.path("results", "tables", "cell_type_composition.csv"),
  row.names = FALSE
)
```

We can visualize the relative cell-type composition across samples using a stacked bar plot.

```r
library(ggplot2)

composition_plot <- ggplot(
  cell_counts,
  aes(x = Sample, y = Percentage, fill = Cell_Type)
) +
  geom_col() +
  labs(
    title = "Cell-type composition across selected samples",
    x = "Sample",
    y = "Annotated cells (%)",
    fill = "Cell type"
  ) +
  theme_classic() +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    )
  )

composition_plot
```

Save the figure:

```r
ggsave(
  filename = file.path(
    "results", "figures", "cell_type_composition.png"
  ),
  plot = composition_plot,
  width = 12,
  height = 7,
  dpi = 300
)
```

### 4.11 Interpret the sample-level results

The composition table and stacked bar plot provide an initial overview of the annotated cell populations across the eight selected samples.

When examining the results, consider:

- Which cell types are represented in each sample?
- Are some cell types more prevalent in tumour samples than in their matched adjacent normal samples?
- Do the four patient pairs show similar or different patterns?
- Are there cell types that are present in only a subset of samples?

These comparisons are descriptive. Differences in cell percentages do not, by themselves, establish statistically significant changes in cell abundance.

Also, the number and percentage of cells recovered during single-cell processing do not necessarily represent the original proportions of cells in the tissue. Technical factors, tissue processing, cell recovery, and annotation can all influence the observed composition.

Formal differential abundance analysis will be addressed in a later module.

### 4.12 Save the prepared data

Finally, save the combined expression matrix and its associated metadata so that we can use them in subsequent steps without repeating the loading and preparation process.

```r
saveRDS(
  combined_counts,
  file.path("data", "raw", "selected_raw_counts.rds")
)

saveRDS(
  cell_metadata,
  file.path("data", "raw", "cell_metadata.rds")
)

saveRDS(
  selected_annotation,
  file.path("data", "raw", "selected_cell_annotations.rds")
)
```

At this stage, we have:

- Selected eight samples representing four matched patient pairs.
- Inspected the expression matrices and verified their gene identifiers.
- Combined the selected matrices into one sparse expression matrix.
- Prepared cell-level sample metadata.
- Inspected and matched the authors' cell annotations.
- Generated an initial summary of cell-type composition across samples.

The dataset is now organized for the next stage of the course: quality control and preprocessing.
