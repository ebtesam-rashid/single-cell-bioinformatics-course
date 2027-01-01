# Module 01 — Dataset Discovery, Screening and Sample-Level Analysis

## Module overview

This module introduces the first stage of a single-cell RNA-seq bioinformatics workflow: finding a public dataset, understanding the research behind it, retrieving the relevant files, inspecting the data and metadata, and selecting samples for downstream analysis.

The practical uses the prostate cancer single-cell RNA-seq dataset **GSE181294**. Students will begin by reading the original research paper, locating the dataset in the Gene Expression Omnibus (GEO), and downloading the relevant supplementary files.

The main practical focuses on four patients for whom both tumour and adjacent-normal samples are available:

- PCA17
- PCA19
- PCA20
- PCA22

This gives eight samples representing four matched tumour–adjacent-normal pairs.

The five samples labelled HP0–HP4 will be investigated separately as an additional exercise. They should not automatically be considered equivalent to healthy controls.

This module focuses on dataset discovery, screening and descriptive sample-level analysis. It does not perform formal differential abundance or differential expression analysis.

## Learning objectives

By the end of this module, students should be able to:

1. Read a research paper and identify the associated public sequencing dataset.
2. Navigate GEO and retrieve relevant supplementary files.
3. Understand the difference between expression data and cell annotation metadata.
4. Inspect downloaded files and identify their formats and contents.
5. Examine the structure and completeness of an annotation table.
6. Understand sample identifiers and the experimental design.
7. Select and validate matched tumour–adjacent-normal samples.
8. Summarize cell numbers and cell-type composition across samples.
9. Generate descriptive visualizations and interpret their results.
10. Organize and save analysis outputs for use in subsequent modules.

---

# 1. Dataset discovery and study background

## 1.1 Start with the research paper

Before downloading any data, read the original research paper associated with the dataset.

**Study:**

Hirz T. et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*. Nature Communications, 14, 663.

- [Read the original paper](https://www.nature.com/articles/s41467-023-36325-2)
- [Access the GEO dataset — GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)

The dataset contains single-cell RNA-sequencing data from human prostate tissue.

**Study information**

| Feature | Description |
|---|---|
| Organism | *Homo sapiens* |
| Tissue | Human prostate tissue |
| Technology | 10x Genomics single-cell RNA sequencing |
| Study accession | GSE181294 |
| Publication year | 2023 |

The complete annotation dataset contains 165,159 cells from 37 samples, with 31 annotated cell types.

## 1.2 Understand the study design

The study includes three groups relevant to this practical:

| Group | Description | Number of samples |
|---|---|---:|
| Tumour | Prostate tumour tissue | 18 |
| Adjacent normal | Non-tumour tissue collected adjacent to the tumour | 14 |
| HP-labelled | Samples labelled HP0–HP4 | 5 |

The main practical will use four patients with both tumour and adjacent-normal samples.

| Patient | Adjacent-normal sample | Tumour sample | Grade indicated in sample ID |
|---|---|---|---|
| PCA17 | SCG-PCA17-N-LG | SCG-PCA17-T-LG | LG |
| PCA19 | SCG-PCA19-N-HG | SCG-PCA19-T-HG | HG |
| PCA20 | SCG-PCA20-N-LG | SCG-PCA20-T-LG | LG |
| PCA22 | SCG-PCA22-N-HG | SCG-PCA22-T-HG | HG |

**Why use matched samples?**

Tumour and adjacent-normal samples from the same patient form a paired study design. This allows us to examine differences within the same patient, reducing some of the variation associated with differences between individuals.

The four patients represent four biological pairs, not eight independent patients.

The HP-labelled samples will be kept separate from the main practical. Their clinical and experimental context should be checked in the publication and GEO records before deciding how to interpret them.

## 1.3 Questions to consider while reading the paper

Before proceeding, identify the following information from the publication:

1. What is the main biological question addressed by the study?
2. Why did the authors use single-cell RNA sequencing?
3. What tissue and patient groups were investigated?
4. How many samples were included?
5. What sequencing technology was used?
6. What supplementary data are available?
7. Which GEO accession is associated with the study?

**Your task:** Write a short summary of the study design in your own words. Identify the samples and experimental groups that could be relevant to your research question.

The aim is not simply to find a dataset. It is to understand what was measured, how the samples were collected, and whether the available data can answer a biological question.

---

# 2. Retrieve the dataset from GEO

## 2.1 Navigate to the GEO record

Open the GEO accession:

[GSE181294 — Gene Expression Omnibus](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)

Explore the GEO record and identify:

- The series title and description.
- The organism and experimental platform.
- The individual sample records.
- The supplementary files.
- The relationship between the series, samples and supplementary data.

GEO records contain several levels of information. The series describes the overall study, while individual sample records provide information about the specimens or experiments included in that study.

Do not assume that every sample in a series belongs to the same biological group.

## 2.2 Identify the relevant supplementary files

Two supplementary files are particularly relevant to this practical.

| File | Description | Purpose |
|---|---|---|
| `GSE181294_RAW.tar` | Archive containing supplementary expression-data files | Provides access to the expression data |
| `GSE181294_scRNAseq.ano.csv.gz` | Cell annotation table | Contains cell identifiers, cell-type labels and sample identifiers |

The annotation file contains one row per annotated cell. It provides information about the cell and its assigned cell type, but it is not a gene-expression count matrix.

The expression data and annotation data have different purposes:

- **Expression data:** contains measurements of gene expression for individual cells.
- **Annotation data:** provides information about cells, including their assigned cell types and sample of origin.

Both are important for understanding and analysing a single-cell dataset.

## 2.3 Select the samples for the practical

The main analysis will use the eight samples belonging to PCA17, PCA19, PCA20 and PCA22.

The HP-labelled samples will be investigated separately.

When GEO provides a custom-download option for the supplementary expression data:

1. Open the supplementary file download section.
2. Locate the expression-data archive and its available custom-download option.
3. Examine the sample records and available file names.
4. Identify the files corresponding to the eight matched samples.
5. Also identify the five HP-labelled samples for the additional exercise.
6. Select the relevant files and download them.
7. Download the annotation file as well.

The exact selection interface and available file-level options may vary. Use the sample records and file names to verify what is being selected rather than relying only on the order in which files appear.

**Important:** The annotation table should be retained in its complete form for the initial screening. Do not restrict it to the eight main samples before examining the overall study.

If the custom-download interface does not allow the desired sample-level selection, download the available expression archive and document which files correspond to the selected samples.

## 2.4 Organize the downloaded files

Create a project directory for this module.

The following structure will be used throughout the practical:

```text
Module01_Dataset_Discovery/
│
├── README.md
│
├── data/
│   ├── raw/
│   │   ├── GSE181294_RAW.tar
│   │   └── GSE181294_scRNAseq.ano.csv.gz
│   │
│   └── processed/
│
└── results/
    ├── tables/
    └── figures/
```

Place the original downloaded files in `data/raw/`.

**Why keep the original files?**

Raw downloaded files should remain unchanged. Processed data, tables and figures should be stored separately. This makes the analysis easier to reproduce and allows the original data to be revisited if a mistake is identified.

## 2.5 Prepare the R environment

Open R or RStudio and set the working directory to the module folder.

Check the current working directory:

```r
getwd()
```

If necessary, set it to the location of your module directory using RStudio's working-directory options or `setwd()`.

Install the required packages if they are not already available:

```r
required_packages <- c(
  "tidyverse"
)

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg)
  }
}
```

Load the package:

```r
library(tidyverse)
```

Create the project directories:

```r
data_dir <- "data"
raw_dir <- file.path(data_dir, "raw")
processed_dir <- file.path(data_dir, "processed")

table_dir <- file.path("results", "tables")
figure_dir <- file.path("results", "figures")

dir.create(
  raw_dir,
  recursive = TRUE,
  showWarnings = FALSE
)

dir.create(
  processed_dir,
  recursive = TRUE,
  showWarnings = FALSE
)

dir.create(
  table_dir,
  recursive = TRUE,
  showWarnings = FALSE
)

dir.create(
  figure_dir,
  recursive = TRUE,
  showWarnings = FALSE
)
```

Check that the downloaded files are present:

```r
list.files(raw_dir)
```

Check their sizes and modification dates:

```r
file.info(
  list.files(
    raw_dir,
    full.names = TRUE
  )
)[, c("size", "mtime")]
```

**Your task:** Confirm that the files were downloaded successfully and are stored in the correct directory.

---

# 3. Inspect the downloaded files

Before importing or analysing data, determine what the downloaded files contain.

This is an important step when working with an unfamiliar public dataset. File extensions alone do not provide enough information about the structure or contents of a dataset.

## 3.1 Inspect the expression archive

The expression data are provided in a TAR archive.

A TAR file is a container that can hold multiple files. The archive should be inspected before extracting its contents.

First, identify the archive path:

```r
expression_archive <- file.path(
  raw_dir,
  "GSE181294_RAW.tar"
)
```

List the files inside the archive without extracting them:

```r
archive_contents <- untar(
  expression_archive,
  list = TRUE
)

head(archive_contents, 20)
```

Count the number of files:

```r
length(archive_contents)
```

Inspect the file extensions:

```r
file_extensions <- tools::file_ext(
  archive_contents
)

table(file_extensions)
```

You can also inspect the complete list:

```r
archive_contents
```

**Why inspect the archive first?**

A single archive may contain multiple expression matrices, one file per sample, or other supplementary files. The file names and formats determine how the data should be extracted and imported.

Do not assume that all GEO expression files use the same format.

## 3.2 Understand the expression files

Examine the file names and identify the files corresponding to the selected samples.

For each expression file, determine:

- Which sample does the file represent?
- What is the file format?
- Does it contain raw counts or processed expression values?
- Are genes represented by rows or columns?
- Are cells represented by rows or columns?
- Are gene identifiers gene symbols, Ensembl IDs or another identifier type?
- Are cell barcodes available?
- Does the file contain one matrix or multiple components?

A single-cell expression matrix generally represents genes and cells as two dimensions.

For example:

| | Cell barcode 1 | Cell barcode 2 | Cell barcode 3 |
|---|---:|---:|---:|
| Gene A | 0 | 2 | 1 |
| Gene B | 4 | 0 | 3 |
| Gene C | 1 | 1 | 0 |

This is an illustrative example, not the actual structure of the downloaded expression files.

The number of rows and columns, the file format and the available identifiers should be established from the actual files.

**Important:** Do not interpret a matrix as raw counts simply because it contains numerical values. Check the GEO record and supplementary file descriptions to determine whether the values are raw counts, normalized values or another processed measurement.

## 3.3 Extract expression files when required

After inspecting the archive, extract the relevant files into a separate directory.

Create an extraction directory:

```r
expression_dir <- file.path(
  processed_dir,
  "expression_files"
)

dir.create(
  expression_dir,
  recursive = TRUE,
  showWarnings = FALSE
)
```

If the archive contains the required files and you have sufficient disk space, extract its contents:

```r
untar(
  expression_archive,
  exdir = expression_dir
)
```

Inspect the extracted files:

```r
list.files(
  expression_dir,
  recursive = TRUE
)
```

If the archive is large and contains files that are not needed for this practical, extract only the relevant files after confirming their exact names in `archive_contents`.

## 3.4 Screen the expression data

The purpose of this step is to establish whether the downloaded expression files are suitable for subsequent analysis.

For each selected sample, document:

| Screening item | What to establish |
|---|---|
| File identity | Which sample does the file represent? |
| File format | What format is used? |
| Matrix dimensions | How many genes and cells are represented? |
| Gene identifiers | What type of gene identifiers are used? |
| Cell identifiers | Are cell barcodes available? |
| Expression values | Are they raw counts or processed values? |
| Sample coverage | Does the file correspond to the expected sample? |

**Your task:** Prepare a short expression-file inventory. Include the sample identifier, file name, format and available dimensions.

Do not proceed to expression-based quality control at this stage. That will be addressed in the subsequent preprocessing module.

---

# 4. Read and inspect the annotation data

The annotation file provides the cell-level information needed for the sample screening and composition analysis.

## 4.1 Import the annotation table

Identify the annotation file:

```r
annotation_file <- file.path(
  raw_dir,
  "GSE181294_scRNAseq.ano.csv.gz"
)
```

Import the file:

```r
annotation <- readr::read_csv(
  annotation_file,
  show_col_types = FALSE
)
```

Inspect the imported data:

```r
dim(annotation)

names(annotation)

head(annotation)

glimpse(annotation)
```

The annotation table contains three main fields:

- Cell identifier.
- `cells`: annotated cell type.
- `sample`: sample identifier.

The original cell identifier column may have an automatically generated column name because its header is unnamed.

Inspect the column names and identify the cell identifier column before proceeding.

For consistency, rename the first column to `cell_id` if it contains the cell identifiers:

```r
names(annotation)[1] <- "cell_id"

names(annotation)
```

Check the first few rows again:

```r
head(annotation)
```

## 4.2 Examine the dataset dimensions

Calculate the number of annotated cells and columns:

```r
n_cells <- nrow(annotation)

n_columns <- ncol(annotation)

n_cells
n_columns
```

The complete annotation table contains:

- 165,159 rows (cells).
- 3 columns.

Each row represents one annotated cell. Therefore, the number of rows corresponds to the number of annotated cells represented in the annotation file.

## 4.3 Check missing values

Before performing any analysis, examine whether the annotation table contains missing values.

```r
missing_summary <- annotation %>%
  summarise(
    across(
      everything(),
      ~ sum(is.na(.x))
    )
  )

missing_summary
```

Check specifically for missing sample and cell-type annotations:

```r
annotation %>%
  summarise(
    missing_cell_id = sum(is.na(cell_id)),
    missing_sample = sum(is.na(sample)),
    missing_celltype = sum(is.na(cells))
  )
```

Missing annotations can affect sample-level cell counts and cell-type composition.

Do not remove missing values automatically. First identify which fields are affected and consider how this may influence the analysis.

## 4.4 Check cell identifier uniqueness

Cell identifiers are important because they allow expression measurements to be linked to cell-level metadata.

Check whether the cell identifiers are unique:

```r
sum(duplicated(annotation$cell_id))
```

If duplicate identifiers are present, investigate their origin before attempting to match the annotation table to expression data.

Also check the number of unique identifiers:

```r
n_distinct(annotation$cell_id)
```

The number of unique identifiers should be considered alongside the number of annotation rows.

## 4.5 Identify the number of samples and cell types

Calculate the number of unique samples and annotated cell types:

```r
n_samples <- n_distinct(annotation$sample)

n_celltypes <- n_distinct(annotation$cells)

n_samples
n_celltypes
```

Inspect the sample identifiers:

```r
sort(unique(annotation$sample))
```

Inspect the annotated cell types:

```r
sort(unique(annotation$cells))
```

The complete dataset contains 37 samples and 31 annotated cell types.

## 4.6 Save the initial dataset summary

Create a small summary table:

```r
dataset_overview <- tibble(
  metric = c(
    "Number of annotated cells",
    "Number of samples",
    "Number of annotated cell types"
  ),
  value = c(
    n_cells,
    n_samples,
    n_celltypes
  )
)

dataset_overview
```

Save the table:

```r
write_csv(
  dataset_overview,
  file.path(
    table_dir,
    "dataset_overview.csv"
  )
)
```

**Interpretation questions**

1. What does each row of the annotation table represent?
2. What is the difference between a cell identifier and a sample identifier?
3. Does the annotation file contain gene-expression measurements?
4. Why do we need both expression data and annotation data?
5. Why is it important to check cell identifier uniqueness?

---

# 5. Match the expression data to the annotation

Expression data and annotation metadata must refer to the same cells if they are to be analysed together.

The cell identifier is the link between these two data sources.

At this stage, the objective is to understand how the data can be matched, not to perform expression-based quality control.

## 5.1 Identify the cell identifiers

Inspect the cell identifiers in the annotation table:

```r
head(annotation$cell_id)
```

Examine the cell identifiers in the expression data using the appropriate import method for the actual file format.

For example, if the expression matrix has cell barcodes as column names:

```r
# Replace expression_matrix with the matrix
# imported using the appropriate method.

head(colnames(expression_matrix))
```

If cells are represented by rows instead, inspect the row names:

```r
head(rownames(expression_matrix))
```

These are alternative examples. Use the one that matches the actual structure of the downloaded matrix.

## 5.2 Check whether the identifiers match

Once the expression matrix has been imported, identify the cell identifiers in the expression data and compare them with the annotation table.

For a matrix with cells in columns:

```r
expression_cell_ids <- colnames(expression_matrix)

sum(
  expression_cell_ids %in% annotation$cell_id
)
```

Calculate the proportion of expression-data cells with matching annotations:

```r
mean(
  expression_cell_ids %in% annotation$cell_id
)
```

For a matrix with cells in rows, use:

```r
expression_cell_ids <- rownames(expression_matrix)
```

The matching procedure must reflect the actual matrix orientation.

**Important:** Cell identifiers may have prefixes or suffixes that differ between files. Do not modify identifiers simply to force a match. First investigate whether the difference is caused by sample-specific prefixes, file-processing conventions or a genuine mismatch.

## 5.3 Check sample coverage

For every selected sample, establish whether the expected expression file is available and whether its cells can be linked to the annotation table.

Prepare a screening table containing:

- Sample identifier.
- Expression file name.
- Number of expression-data cells.
- Number of annotated cells.
- Number and percentage of matching cell identifiers.

A mismatch does not necessarily mean the data are unusable, but it must be investigated before combining the two data sources.

**Your task:** Document whether the expression data and annotation table can be matched for all eight main samples.

---

# 6. Understand sample identifiers and study groups

Sample identifiers often contain information about the patient, tissue type and other experimental characteristics.

Understanding these identifiers is essential before selecting samples or comparing biological conditions.

For example:

`SCG-PCA17-N-LG`

| Component | Meaning |
|---|---|
| SCG | Study sample prefix |
| PCA17 | Patient identifier |
| N | Adjacent-normal tissue |
| LG | Grade indicated in the sample identifier |

Another example:

`SCG-PCA19-T-HG`

Here, `T` indicates tumour tissue and `HG` indicates high-grade classification.

**Important:** These characteristics are inferred from the sample identifiers. They should be checked against the GEO sample records and publication. In particular, a grade encoded in a sample identifier should not automatically be treated as a separate grade measurement for an adjacent-normal specimen.

## 6.1 Create sample-level metadata

Extract the patient identifier, tissue group and grade information from the sample names.

```r
sample_metadata <- annotation %>%
  distinct(sample) %>%
  mutate(
    patient_id = str_extract(
      sample,
      "PCA\\d+"
    ),

    tissue = case_when(
      str_detect(sample, "-N-") ~ "Adjacent normal",
      str_detect(sample, "-T-") ~ "Tumour",
      str_detect(sample, "^HP") ~ "HP-labelled",
      TRUE ~ "Other"
    ),

    grade = case_when(
      str_detect(sample, "-LG$") ~ "Low grade",
      str_detect(sample, "-HG$") ~ "High grade",
      TRUE ~ NA_character_
    )
  )

print(sample_metadata, n = Inf)
```

Inspect the resulting metadata carefully.

**Why is this important?**

A sample identifier is not simply a label. It can encode information about the experimental design. Understanding that information is essential before selecting samples or comparing biological conditions.

The extracted information is a convenient starting point, but the original study records remain the source for confirming sample characteristics.

## 6.2 Summarize the complete dataset by group

Add the sample-level metadata to the annotation table and calculate the number of cells in each group.

```r
group_summary <- annotation %>%
  left_join(
    sample_metadata,
    by = "sample"
  ) %>%
  count(
    tissue,
    name = "n_cells"
  ) %>%
  mutate(
    percentage = 100 * n_cells / sum(n_cells)
  )

group_summary
```

Expected group-level cell totals:

| Group | Cells |
|---|---:|
| Adjacent normal | 69,790 |
| Tumour | 69,760 |
| HP-labelled | 25,609 |
| Total | 165,159 |

These totals provide an overview of the complete annotated dataset. They do not imply that the groups contain equal numbers of samples.

If your results differ from the expected values, investigate the sample classification and missing annotations before proceeding.

Save the summary:

```r
write_csv(
  group_summary,
  file.path(
    table_dir,
    "dataset_group_summary.csv"
  )
)
```

---

# 7. Select and validate the four matched patient pairs

The main practical will focus on four patients with both tumour and adjacent-normal samples.

This selection provides a manageable example of paired sample-level analysis.

## 7.1 Define the selected patients

```r
selected_patients <- c(
  "PCA17",
  "PCA19",
  "PCA20",
  "PCA22"
)
```

Define the corresponding sample identifiers:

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

## 7.2 Validate the matched pairs

Before filtering the annotation table, confirm that each selected patient has both tissue types.

```r
pair_validation <- sample_metadata %>%
  filter(
    patient_id %in% selected_patients
  ) %>%
  group_by(patient_id) %>%
  summarise(
    n_samples = n(),

    has_normal = any(
      tissue == "Adjacent normal"
    ),

    has_tumour = any(
      tissue == "Tumour"
    ),

    .groups = "drop"
  ) %>%
  mutate(
    valid_pair = (
      n_samples == 2 &
      has_normal &
      has_tumour
    )
  )

pair_validation
```

All four patients should have one adjacent-normal sample and one tumour sample.

Check that all pairs are valid:

```r
stopifnot(
  nrow(pair_validation) == 4,
  all(pair_validation$valid_pair)
)
```

Also confirm that the selected sample identifiers exist in the annotation table:

```r
setdiff(
  selected_samples,
  unique(annotation$sample)
)
```

The result should be an empty character vector. If it is not, investigate the sample identifiers before continuing.

## 7.3 Create the selected annotation dataset

Filter the annotation table to retain the eight selected samples.

```r
paired_annotation <- annotation %>%
  filter(
    sample %in% selected_samples
  ) %>%
  left_join(
    sample_metadata,
    by = "sample"
  )

dim(paired_annotation)

n_distinct(paired_annotation$sample)

n_distinct(paired_annotation$patient_id)
```

The selected dataset should contain:

- 8 samples.
- 4 patients.
- 53,302 annotated cells.

Expected tissue totals:

| Tissue | Cells |
|---|---:|
| Adjacent normal | 27,525 |
| Tumour | 25,777 |
| Total | 53,302 |

Check the totals:

```r
paired_annotation %>%
  count(
    tissue,
    name = "n_cells"
  )
```

Check the number of cells per sample:

```r
paired_annotation %>%
  count(
    patient_id,
    tissue,
    sample,
    name = "n_cells"
  ) %>%
  arrange(
    patient_id,
    tissue
  )
```

Save the selected annotation dataset:

```r
saveRDS(
  paired_annotation,
  file.path(
    processed_dir,
    "paired_sample_annotations.rds"
  )
)
```

**Interpretation questions**

1. Why are these four patients suitable for a paired comparison?
2. How many biological pairs are included?
3. Why should the eight samples not be treated as eight independent patients?
4. What could happen if a patient with only a tumour sample were included in a paired comparison?

---

# 8. Analyse cell numbers across the eight samples

The number of cells recovered from each sample is an important initial dataset-screening measure.

A sample with substantially fewer cells than other samples may provide less information for downstream analysis. However, cell recovery alone does not establish sample quality.

## 8.1 Calculate the number of cells per sample

```r
sample_cell_counts <- paired_annotation %>%
  count(
    patient_id,
    tissue,
    sample,
    name = "n_cells"
  ) %>%
  arrange(
    patient_id,
    tissue
  )

sample_cell_counts
```

Save the results:

```r
write_csv(
  sample_cell_counts,
  file.path(
    table_dir,
    "GSE181294_sample_cell_counts.csv"
  )
)
```

## 8.2 Visualize sample-level cell numbers

```r
p_sample_counts <- ggplot(
  sample_cell_counts,
  aes(
    x = sample,
    y = n_cells,
    fill = tissue
  )
) +
  geom_col(
    width = 0.75
  ) +
  scale_fill_manual(
    values = c(
      "Adjacent normal" = "#377EB8",
      "Tumour" = "#E64B35"
    )
  ) +
  labs(
    title = "Cell numbers across the selected samples",
    x = "Sample",
    y = "Number of annotated cells",
    fill = "Tissue"
  ) +
  theme_classic() +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    )
  )

p_sample_counts
```

Save the figure:

```r
ggsave(
  file.path(
    figure_dir,
    "sample_cell_counts.png"
  ),
  p_sample_counts,
  width = 10,
  height = 6,
  dpi = 300
)
```

## 8.3 Interpret the results

Compare cell recovery between tumour and adjacent-normal samples from the same patient. Also examine variation between patients.

Differences in recovered cell numbers can reflect:

- Tissue processing.
- Tissue dissociation efficiency.
- Cell capture efficiency.
- Sequencing and data-processing factors.
- Biological differences between samples.

The number of recovered cells should not be interpreted as the abundance of a cell type in the original tissue without considering these factors.

**Your task:** Identify the samples with the highest and lowest cell recovery. Are the differences similar across the four patients? What factors might explain the observed variation?

---

# 9. Analyse cell-type composition

The annotation table assigns each cell to a cell type. This allows the distribution of annotated cell types to be summarized across samples.

Two complementary measurements will be calculated:

- **Cell-type counts:** the number of cells assigned to each cell type in a sample.
- **Cell-type percentages:** the proportion of annotated cells represented by each cell type in that sample.

These measurements answer different questions. Counts describe the number of recovered annotated cells, while percentages describe their relative composition.

## 9.1 Calculate cell-type counts per sample

```r
sample_celltype_counts <- paired_annotation %>%
  count(
    patient_id,
    tissue,
    sample,
    cells,
    name = "n_cells"
  ) %>%
  arrange(
    patient_id,
    sample,
    cells
  )

sample_celltype_counts
```

Save the table:

```r
write_csv(
  sample_celltype_counts,
  file.path(
    table_dir,
    "GSE181294_sample_celltype_counts.csv"
  )
)
```

Each row represents one cell type within one sample.

## 9.2 Calculate cell-type percentages

For each sample, the percentage is calculated as:

\[
\text{Cell-type percentage} =
\frac{\text{Number of cells of a given type}}
{\text{Total annotated cells in that sample}}
\times 100
\]

Calculate the percentages:

```r
sample_celltype_percentages <- sample_celltype_counts %>%
  group_by(sample) %>%
  mutate(
    total_cells = sum(n_cells),
    percentage = 100 * n_cells / total_cells
  ) %>%
  ungroup()

sample_celltype_percentages
```

Save the percentage table:

```r
write_csv(
  sample_celltype_percentages,
  file.path(
    table_dir,
    "GSE181294_sample_celltype_percentages.csv"
  )
)
```

**Why calculate percentages separately for each sample?**

Samples may contain different total numbers of cells. Comparing raw counts alone can therefore be misleading.

For example, a sample with twice as many recovered cells may have twice as many cells of a particular type even when the relative proportions are identical.

Within-sample percentages help describe the relative composition of each sample.

## 9.3 Visualize detailed cell-type composition

```r
p_detailed_composition <- ggplot(
  sample_celltype_percentages,
  aes(
    x = sample,
    y = percentage,
    fill = cells
  )
) +
  geom_col(
    width = 0.85
  ) +
  labs(
    title = "Cell-type composition across the eight samples",
    x = "Sample",
    y = "Cells within sample (%)",
    fill = "Cell type"
  ) +
  theme_classic() +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    ),
    legend.position = "right"
  )

p_detailed_composition
```

Save the figure:

```r
ggsave(
  file.path(
    figure_dir,
    "detailed_celltype_composition.png"
  ),
  p_detailed_composition,
  width = 12,
  height = 7,
  dpi = 300
)
```

## 9.4 Interpret the results

The stacked bar plot shows the relative contribution of each annotated cell type within each sample.

Look for:

- Cell types that represent a large proportion of the samples.
- Cell types that appear to differ between tumour and adjacent-normal samples.
- Differences between patients.
- Patterns that appear consistent across the four matched pairs.

The plot is descriptive. It does not establish that a cell type is statistically increased or decreased in tumour tissue.

**Your task:** Identify three cell types that show noticeable differences between at least some tumour and adjacent-normal samples. Check whether the same pattern is observed in all four patients.

---

# 10. Compare broad cell-type composition

Detailed cell annotations can contain many related populations. A broader classification can make the overall composition easier to inspect.

For this module, broad grouping is an additional descriptive step. It should not replace the original cell-type annotations.

Broad categories must be created using the biological meaning of the original labels. Avoid grouping cell types solely because their names contain similar words.

## 10.1 Examine the original cell-type labels

Start by listing the cell types:

```r
sort(
  unique(paired_annotation$cells)
)
```

Create a table showing the number of cells assigned to each original cell type:

```r
paired_annotation %>%
  count(
    cells,
    sort = TRUE
  )
```

Review the labels and identify which populations could reasonably be combined into broader categories.

For example, broad categories might include:

- T cells.
- NK cells.
- B and plasma cells.
- Monocytes and macrophages.
- Dendritic cells.
- Endothelial cells.
- Fibroblasts.
- Pericytes.
- Mast cells.
- Epithelial and tumour cells.

These are examples of possible categories. The final mapping must be checked against the actual annotations and their biological definitions.

## 10.2 Create a reviewed cell-type mapping

Rather than relying on automatic text matching, create an explicit mapping between the original annotations and the broad categories.

First, inspect the original labels and construct the mapping table:

```r
celltype_mapping <- tibble(
  cells = c(
    # Enter the exact original cell-type labels here
  ),

  broad_celltype = c(
    # Enter the corresponding broad category
  )
)
```

The number and order of entries in the two vectors must match.

For example, if the original dataset contains several T-cell subtypes, each can be assigned to the broader category `"T cells"` after reviewing the biological definitions.

Check that every original label has a mapping:

```r
unmapped_celltypes <- setdiff(
  unique(paired_annotation$cells),
  celltype_mapping$cells
)

unmapped_celltypes
```

Check that no original label has been mapped more than once:

```r
celltype_mapping %>%
  count(cells) %>%
  filter(n > 1)
```

Both checks should be reviewed before proceeding.

Join the mapping to the annotation data:

```r
paired_annotation <- paired_annotation %>%
  left_join(
    celltype_mapping,
    by = "cells"
  )
```

Check the mapping:

```r
paired_annotation %>%
  distinct(
    cells,
    broad_celltype
  ) %>%
  arrange(
    broad_celltype,
    cells
  )
```

Check whether any cells remain unmapped:

```r
sum(
  is.na(paired_annotation$broad_celltype)
)
```

Do not silently assign unmapped populations to `"Other"` without first reviewing them.

## 10.3 Calculate broad cell-type counts and percentages

```r
broad_celltype_counts <- paired_annotation %>%
  count(
    patient_id,
    tissue,
    sample,
    broad_celltype,
    name = "n_cells"
  ) %>%
  group_by(sample) %>%
  mutate(
    total_cells = sum(n_cells),
    percentage = 100 * n_cells / total_cells
  ) %>%
  ungroup()

broad_celltype_counts
```

Save the results:

```r
write_csv(
  broad_celltype_counts,
  file.path(
    table_dir,
    "broad_celltype_counts.csv"
  )
)
```

## 10.4 Visualize broad composition

```r
p_broad_composition <- ggplot(
  broad_celltype_counts,
  aes(
    x = sample,
    y = percentage,
    fill = broad_celltype
  )
) +
  geom_col(
    width = 0.85
  ) +
  labs(
    title = "Broad cell-type composition across samples",
    x = "Sample",
    y = "Cells within sample (%)",
    fill = "Broad cell type"
  ) +
  theme_classic() +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    )
  )

p_broad_composition
```

Save the figure:

```r
ggsave(
  file.path(
    figure_dir,
    "broad_celltype_composition.png"
  ),
  p_broad_composition,
  width = 11,
  height = 7,
  dpi = 300
)
```

## 10.5 Interpret the results

Broad categories can help identify major differences in the cellular composition of the selected samples.

However, combining cell types can hide important differences between related populations. Detailed and broad summaries should therefore be considered together.

**Your task:** Compare the detailed and broad composition plots. Which biological details become less visible after combining cell types? Are the broad categories appropriate for the biological question?

---

# 11. Compare tumour and adjacent-normal samples within patients

The paired design allows cell-type percentages to be examined within each patient.

This section provides a descriptive comparison. It is not a formal differential abundance analysis.

## 11.1 Prepare the paired composition data

Start with the detailed cell-type percentages:

```r
paired_composition <- sample_celltype_percentages %>%
  select(
    patient_id,
    tissue,
    sample,
    cells,
    percentage
  )

paired_composition
```

## 11.2 Prepare a complete patient-by-cell-type comparison

Some cell types may not be observed in every sample.

For example, a particular annotated cell type may be present in one sample but absent from another. If we pivot the observed data directly, some comparisons may become missing values.

For this descriptive analysis, create a complete combination of the four patients, two tissue groups and all observed cell types. Then assign zero to combinations that were not observed in the annotation table.

```r
complete_composition <- expand_grid(
  patient_id = selected_patients,

  tissue = c(
    "Adjacent normal",
    "Tumour"
  ),

  cells = sort(
    unique(paired_composition$cells)
  )
) %>%
  left_join(
    paired_composition %>%
      select(
        patient_id,
        tissue,
        cells,
        percentage
      ),

    by = c(
      "patient_id",
      "tissue",
      "cells"
    )
  ) %>%
  mutate(
    percentage = replace_na(
      percentage,
      0
    )
  )
```

**Important:** A zero here means that no cells of that annotated type were observed in that sample's annotation table. It does not mean that the cell type is biologically absent from the original tissue.

## 11.3 Create the paired comparison table

```r
paired_comparison <- complete_composition %>%
  pivot_wider(
    names_from = tissue,
    values_from = percentage
  ) %>%
  mutate(
    difference = Tumour - `Adjacent normal`
  ) %>%
  arrange(
    cells,
    patient_id
  )

paired_comparison
```

The `difference` column represents the tumour percentage minus the adjacent-normal percentage for the same patient and cell type.

- Positive values indicate a higher relative percentage in the tumour sample.
- Negative values indicate a lower relative percentage in the tumour sample.
- Values close to zero indicate similar observed percentages.

Save the table:

```r
write_csv(
  paired_comparison,
  file.path(
    table_dir,
    "paired_celltype_comparison.csv"
  )
)
```

## 11.4 Visualize paired differences

```r
p_paired_difference <- ggplot(
  paired_comparison,
  aes(
    x = patient_id,
    y = difference
  )
) +
  geom_hline(
    yintercept = 0,
    linetype = "dashed",
    colour = "grey50"
  ) +
  geom_point(
    size = 2
  ) +
  facet_wrap(
    ~ cells,
    scales = "free_y"
  ) +
  labs(
    title = "Within-patient differences in cell-type percentages",
    x = "Patient",
    y = "Tumour minus adjacent-normal percentage"
  ) +
  theme_classic()

p_paired_difference
```

Save the figure:

```r
ggsave(
  file.path(
    figure_dir,
    "paired_celltype_difference.png"
  ),
  p_paired_difference,
  width = 12,
  height = 9,
  dpi = 300
)
```

## 11.5 Interpret the paired differences

This plot helps examine whether the direction of a difference is consistent across patients.

For each cell type, consider:

1. Is the tumour percentage higher or lower than the adjacent-normal percentage?
2. Is the direction of the difference consistent across the four patients?
3. Are the differences similar in magnitude?
4. Are there patients with patterns that differ from the others?

With only four patient pairs, the results should be interpreted as exploratory. Four pairs are not sufficient to support strong generalizable conclusions about prostate cancer.

Formal differential abundance analysis will be addressed in a later module.

---

# 12. Investigate the HP-labelled samples

The five samples labelled HP0–HP4 were not included in the main matched-pair analysis.

They should be examined separately.

The purpose of this exercise is to practise investigating sample information rather than assuming that a label identifies a biological group.

## 12.1 Identify the HP-labelled samples

Use the sample metadata:

```r
hp_samples <- sample_metadata %>%
  filter(
    tissue == "HP-labelled"
  )

hp_samples
```

Inspect the number of annotated cells in each sample:

```r
annotation %>%
  filter(
    sample %in% hp_samples$sample
  ) %>%
  count(
    sample,
    name = "n_cells"
  )
```

## 12.2 Investigate the sample descriptions

Return to the original publication and GEO sample records.

For each HP-labelled sample, investigate:

- What does the HP label represent?
- What tissue was collected?
- Is the sample from a healthy individual?
- Is there information about previous disease or treatment?
- Are there differences in sample collection or processing?

Do not classify these samples as healthy controls without supporting information.

## 12.3 Compare the HP-labelled samples descriptively

Once the sample descriptions have been reviewed, students may calculate cell-type composition for these samples using the same approach as the main practical.

**Your task:** Prepare a short report explaining what is known about the HP-labelled samples, what remains uncertain, and whether they are appropriate for comparison with the adjacent-normal samples.

This is an independent investigation. Do not combine these samples with the four matched patient pairs unless the study information supports that decision.

---

# 13. Save the analysis objects and organize the results

Save the main objects so that subsequent modules can reuse the results without repeating the initial screening.

## 13.1 Save the R objects

```r
saveRDS(
  annotation,
  file.path(
    processed_dir,
    "full_annotation.rds"
  )
)

saveRDS(
  sample_metadata,
  file.path(
    processed_dir,
    "sample_metadata.rds"
  )
)

saveRDS(
  paired_annotation,
  file.path(
    processed_dir,
    "paired_sample_annotations.rds"
  )
)

saveRDS(
  sample_celltype_percentages,
  file.path(
    processed_dir,
    "paired_celltype_percentages.rds"
  )
)

saveRDS(
  broad_celltype_counts,
  file.path(
    processed_dir,
    "paired_broad_celltype_composition.rds"
  )
)
```

## 13.2 Review the final project structure

After completing the module, the relevant files should be organized as follows:

```text
Module01_Dataset_Discovery/
│
├── README.md
│
├── data/
│   ├── raw/
│   │   ├── GSE181294_RAW.tar
│   │   └── GSE181294_scRNAseq.ano.csv.gz
│   │
│   └── processed/
│       ├── expression_files/
│       ├── full_annotation.rds
│       ├── sample_metadata.rds
│       ├── paired_sample_annotations.rds
│       ├── paired_celltype_percentages.rds
│       └── paired_broad_celltype_composition.rds
│
└── results/
    ├── tables/
    │   ├── dataset_overview.csv
    │   ├── dataset_group_summary.csv
    │   ├── GSE181294_sample_cell_counts.csv
    │   ├── GSE181294_sample_celltype_counts.csv
    │   ├── GSE181294_sample_celltype_percentages.csv
    │   └── paired_celltype_comparison.csv
    │
    └── figures/
        ├── sample_cell_counts.png
        ├── detailed_celltype_composition.png
        ├── broad_celltype_composition.png
        └── paired_celltype_difference.png
```

The expression-file inventory and any additional screening tables should also be saved in the results directory.

The original downloaded files must remain unchanged.

---

# 14. Scientific considerations

Before moving to the next module, consider the following points:

- The annotation table contains pre-existing cell-type labels. This module does not independently validate those labels.
- The sample-level analysis describes the composition of the cells represented in the supplied annotation file.
- Cell recovery is not equivalent to cell abundance in the original tissue.
- Adjacent-normal tissue is not necessarily equivalent to tissue from a healthy individual. It may differ biologically from healthy prostate tissue.
- HP0–HP4 are kept separate from the main matched-pair analysis until their study context has been investigated.
- Four matched patients provide a useful teaching example of paired analysis, but the small number of biological replicates limits statistical inference.
- The cell-type percentages are descriptive and should not be interpreted as formal differential abundance results.
- The supplied expression data and annotation data have different purposes.
- The annotation table alone cannot be used to reproduce gene-expression quality control.
- Expression data must be checked for sample identity, matrix structure, cell identifiers and expression-value type before they are combined with metadata.
- A cell type not observed in a sample's annotation table should not automatically be interpreted as biologically absent from the original tissue.

---

# 15. Independent exercises

These exercises are intended to assess whether students can apply the workflow rather than simply reproduce the demonstrated commands.

## Exercise 1 — Dataset discovery

Choose a public single-cell RNA-seq study from GEO.

1. Identify the original research paper.
2. Find the associated GEO accession.
3. Describe the study design.
4. Identify the available supplementary files.
5. Explain which files contain expression data and which contain metadata.

## Exercise 2 — Dataset screening

Using GSE181294:

1. Confirm the number of annotated cells, samples and cell types.
2. Identify all sample groups.
3. Investigate the sample identifiers.
4. Identify the four matched patient pairs.
5. Explain why the HP-labelled samples are kept separate.

## Exercise 3 — Expression-data inspection

Using the downloaded expression files:

1. Identify the file format for each selected sample.
2. Determine the number of genes and cells.
3. Identify the type of gene identifiers.
4. Determine whether the expression values represent raw counts or processed values.
5. Check whether cell identifiers can be matched to the annotation table.
6. Prepare a summary of the results.

## Exercise 4 — Sample-level analysis

Using the four matched patient pairs:

1. Calculate the number of annotated cells in each sample.
2. Calculate the number of cells assigned to each cell type.
3. Calculate the percentage of each cell type within each sample.
4. Generate detailed and broad cell-type composition plots.
5. Compare tumour and adjacent-normal samples within each patient.

## Exercise 5 — Interpretation

Prepare a short report addressing the following questions:

1. Which samples have the highest and lowest cell recovery?
2. Which cell types represent the largest proportions of the selected samples?
3. Which cell types show the most noticeable differences between tumour and adjacent-normal samples?
4. Are the observed differences consistent across the four patients?
5. What information is lost when detailed cell types are combined into broad categories?
6. Why can these results not be interpreted as formal differential abundance analysis?
7. What additional information would be needed to interpret the HP-labelled samples?

---

# Completion criteria

Before completing this module, students should be able to demonstrate that they have:

- Read the original research paper and identified the associated GEO dataset.
- Downloaded and organized the relevant supplementary files.
- Inspected the expression archive and documented its contents.
- Imported and screened the annotation table.
- Identified the study groups and sample identifiers.
- Selected and validated the four matched patient pairs.
- Checked whether expression-data cell identifiers can be linked to the annotation table.
- Generated sample-level cell counts and cell-type composition tables.
- Produced and interpreted the descriptive figures.
- Saved the analysis objects and results in the appropriate directories.
- Completed the independent exercises.

---

# References

1. Hirz T. et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*. Nature Communications, 14, 663.
2. [GEO: GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)
3. [Gene Expression Omnibus (GEO)](https://www.ncbi.nlm.nih.gov/geo/)
