# Module 01 — Dataset Download, Screening and Sample-Level Analysis

## Module objectives

This module introduces the first stage of a single-cell RNA-seq analysis workflow: obtaining a public dataset, understanding its structure, examining its metadata, and deciding which samples are suitable for the main analysis.

The practical uses the prostate cancer single-cell RNA-seq dataset **GSE181294**. The analysis focuses on four patients for whom both tumour and adjacent-normal samples are available:

- PCA17
- PCA19
- PCA20
- PCA22

This produces eight samples representing four matched tumour–adjacent-normal pairs.

By the end of this module, students should be able to:

1. Download supplementary data from the Gene Expression Omnibus (GEO).
2. Distinguish between expression data and cell annotation metadata.
3. Inspect an annotation table and understand its structure.
4. Identify sample groups and understand the study design.
5. Select matched tumour–adjacent-normal samples.
6. Summarize cell numbers across samples.
7. Examine cell-type composition at the sample level.
8. Generate and interpret descriptive visualizations.
9. Save analysis results in reusable formats.

---

## 1. Dataset overview

### 1.1 Study background

The dataset comes from the study:

Hirz T. et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*. Nature Communications, 14, 663.

- GEO accession: [GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)
- Organism: *Homo sapiens*
- Technology: 10x Genomics single-cell RNA sequencing
- Tissue: Human prostate tissue

The study includes prostate tumour samples, matched adjacent-normal tissues and five samples labelled HP0–HP4.

The complete annotation dataset contains 165,159 cells from 37 samples, with 31 annotated cell types.

### 1.2 Study design

The study contains three groups relevant to this module:

| Group | Description | Samples |
|---|---|---:|
| Tumour | Prostate tumour tissue | 18 |
| Adjacent normal | Non-tumour tissue collected adjacent to the tumour | 14 |
| HP-labelled | Samples labelled HP0–HP4 | 5 |

The main practical analysis will use four patients with both tumour and adjacent-normal samples.

| Patient | Adjacent-normal sample | Tumour sample | Grade |
|---|---|---|---|
| PCA17 | SCG-PCA17-N-LG | SCG-PCA17-T-LG | LG |
| PCA19 | SCG-PCA19-N-HG | SCG-PCA19-T-HG | HG |
| PCA20 | SCG-PCA20-N-LG | SCG-PCA20-T-LG | LG |
| PCA22 | SCG-PCA22-N-HG | SCG-PCA22-T-HG | HG |

**Why use matched samples?**

Tumour and adjacent-normal samples from the same patient provide a paired study design. This allows comparisons within the same patient, reducing some of the variation associated with differences between individuals.

The four patients represent four biological pairs, not eight independent patients.

The HP-labelled samples will be investigated separately in a student task. They should not automatically be considered equivalent to untreated healthy controls.

---

## 2. Download the dataset

### 2.1 Understand the available files

Two supplementary files are relevant:

| File | Description | Purpose |
|---|---|---|
| `GSE181294_RAW.tar` | Archive containing supplementary expression data files | Provides access to the expression data |
| `GSE181294_scRNAseq.ano.csv.gz` | Cell annotation table | Used in this module for sample screening and cell-type composition analysis |

The annotation file contains one row per annotated cell. It includes a cell identifier, an annotated cell type and the sample from which the cell originated.

**Important distinction:** the annotation table is not a gene-expression count matrix. It contains information about cells and their assigned cell types. The expression files are separate and will be used when the course progresses to expression-based analysis.

### 2.2 Create the project directories

Run the following code from the repository root.

```r
# Install packages if they are not already available
required_packages <- c(
  "tidyverse",
  "data.table",
  "ggplot2",
  "scales"
)

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg)
  }
}

suppressPackageStartupMessages({
  library(tidyverse)
  library(data.table)
  library(ggplot2)
  library(scales)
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

Separating raw data, processed data, tables and figures makes the analysis easier to reproduce. Original downloaded files should remain unchanged. Derived files should be saved separately.

### 2.3 Download the supplementary files

```r
# GEO supplementary file URLs
base_url <- paste0(
  "https://ftp.ncbi.nlm.nih.gov/geo/series/",
  "GSE181nnn/GSE181294/suppl/"
)

annotation_file <- file.path(
  raw_dir,
  "GSE181294_scRNAseq.ano.csv.gz"
)

expression_archive <- file.path(
  raw_dir,
  "GSE181294_RAW.tar"
)

# Download annotation file
if (!file.exists(annotation_file)) {
  download.file(
    url = paste0(base_url, "GSE181294_scRNAseq.ano.csv.gz"),
    destfile = annotation_file,
    mode = "wb"
  )
}

# Download expression archive
if (!file.exists(expression_archive)) {
  download.file(
    url = paste0(base_url, "GSE181294_RAW.tar"),
    destfile = expression_archive,
    mode = "wb"
  )
}

# Check downloaded files
file.info(c(annotation_file, expression_archive))[
  , c("size", "mtime")
]
```

The expression archive is substantially larger than the annotation file. Allow sufficient time and disk space for its download.

### 2.4 Inspect the expression archive

The archive contains supplementary expression files. Inspect its contents before extracting them.

```r
archive_contents <- untar(
  expression_archive,
  list = TRUE
)

head(archive_contents, 20)

length(archive_contents)
```

The `list = TRUE` argument lists the archive contents without extracting them.

The expression archive is retained for subsequent modules. The sample-level composition analysis in this module uses the annotation table rather than reconstructing expression counts.

---

## 3. Read and inspect the annotation data

### 3.1 Import the annotation table

```r
annotation <- readr::read_csv(
  annotation_file,
  show_col_types = FALSE
)

# Inspect the imported data
dim(annotation)
names(annotation)
head(annotation)
glimpse(annotation)
```

The annotation table contains three columns:

- Cell identifier
- `cells`: annotated cell type
- `sample`: sample identifier

The first column may have an automatically generated name because the original file has an unnamed column header.

### 3.2 Examine the dataset dimensions

```r
n_cells <- nrow(annotation)
n_columns <- ncol(annotation)

n_cells
n_columns
```

The complete annotation table contains:

- 165,159 rows (cells)
- 3 columns

Each row represents one cell. Therefore, the number of rows corresponds to the number of annotated cells in the dataset.

### 3.3 Check missing values

Before performing any analysis, check whether the annotation table contains missing values.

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

Check whether any rows have missing sample or cell-type annotations.

```r
annotation %>%
  summarise(
    missing_sample = sum(is.na(sample)),
    missing_celltype = sum(is.na(cells))
  )
```

Missing annotations can affect sample-level cell counts and cell-type composition. Their presence should be investigated rather than silently ignored.

### 3.4 Identify the number of samples and cell types

```r
n_samples <- n_distinct(annotation$sample)
n_celltypes <- n_distinct(annotation$cells)

n_samples
n_celltypes

sort(unique(annotation$sample))
sort(unique(annotation$cells))
```

The complete dataset contains 37 samples and 31 annotated cell types.

### 3.5 Save the initial dataset summary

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

write_csv(
  dataset_overview,
  file.path(table_dir, "dataset_overview.csv")
)
```

---

## 4. Understand the sample identifiers and study groups

Sample identifiers contain information about the patient, tissue type and tumour grade.

For example:

`SCG-PCA17-N-LG`

| Component | Meaning |
|---|---|
| SCG | Study sample prefix |
| PCA17 | Patient identifier |
| N | Adjacent-normal tissue |
| LG | Low-grade tumour classification |

Another example:

`SCG-PCA19-T-HG`

Here, `T` indicates tumour tissue and `HG` indicates high-grade classification.

### 4.1 Create sample-level metadata

The sample identifier can be used to extract patient, tissue and grade information.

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

The extracted metadata allows each sample to be classified according to its patient and tissue group.

**Why is this important?**

A sample identifier is not simply a label. It can encode information about the experimental design. Understanding that information is essential before selecting samples or comparing biological conditions.

### 4.2 Summarize the complete dataset by group

```r
group_summary <- annotation %>%
  left_join(sample_metadata, by = "sample") %>%
  count(tissue, name = "n_cells") %>%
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

Save the summary:

```r
write_csv(
  group_summary,
  file.path(table_dir, "dataset_group_summary.csv")
)
```

---

## 5. Select the four matched patient pairs

### 5.1 Define the patients

The main practical analysis uses four patients:

```r
selected_patients <- c(
  "PCA17",
  "PCA19",
  "PCA20",
  "PCA22"
)
```

The corresponding samples are:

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

### 5.2 Validate the matched pairs

Before filtering the annotation table, confirm that every selected patient has both tissue types.

```r
pair_validation <- sample_metadata %>%
  filter(patient_id %in% selected_patients) %>%
  group_by(patient_id) %>%
  summarise(
    n_samples = n(),
    has_normal = any(tissue == "Adjacent normal"),
    has_tumour = any(tissue == "Tumour"),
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

```r
stopifnot(
  nrow(pair_validation) == 4,
  all(pair_validation$valid_pair)
)
```

This validation prevents accidental inclusion of incomplete patient pairs.

### 5.3 Create the selected annotation dataset

```r
paired_annotation <- annotation %>%
  filter(sample %in% selected_samples) %>%
  left_join(sample_metadata, by = "sample")

dim(paired_annotation)

n_distinct(paired_annotation$sample)
n_distinct(paired_annotation$patient_id)
```

The selected dataset should contain:

- 8 samples
- 4 patients
- 53,302 annotated cells

The expected tissue totals are:

| Tissue | Cells |
|---|---:|
| Adjacent normal | 27,525 |
| Tumour | 25,777 |
| Total | 53,302 |

Check the totals:

```r
paired_annotation %>%
  count(tissue, name = "n_cells")
```

Save the selected annotation dataset:

```r
saveRDS(
  paired_annotation,
  file.path(processed_dir, "paired_sample_annotations.rds")
)
```

---

## 6. Analyse cell numbers across the eight samples

The number of cells recovered from each sample is an important initial dataset-screening measure.

A sample with substantially fewer cells than other samples may provide less information for downstream analysis. However, cell recovery alone does not establish sample quality.

### 6.1 Calculate the number of cells per sample

```r
sample_cell_counts <- paired_annotation %>%
  count(
    patient_id,
    tissue,
    sample,
    name = "n_cells"
  ) %>%
  arrange(patient_id, tissue)

sample_cell_counts
```

Save the results:

```r
write_csv(
  sample_cell_counts,
  file.path(table_dir, "GSE181294_sample_cell_counts.csv")
)
```

### 6.2 Visualize sample-level cell numbers

```r
p_sample_counts <- ggplot(
  sample_cell_counts,
  aes(
    x = sample,
    y = n_cells,
    fill = tissue
  )
) +
  geom_col(width = 0.75) +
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

ggsave(
  file.path(figure_dir, "sample_cell_counts.png"),
  p_sample_counts,
  width = 10,
  height = 6,
  dpi = 300
)
```

**Interpretation**

Compare cell recovery between tumour and adjacent-normal samples from the same patient. Also examine variation between patients.

Differences in recovered cell numbers can reflect tissue processing, dissociation efficiency, capture efficiency and other technical or biological factors.

The number of cells should not be interpreted as the abundance of a cell type in the original tissue without considering these factors.

---

## 7. Analyse cell-type composition

The annotation table assigns each cell to a cell type. This allows the distribution of annotated cell types to be summarized across samples.

Two complementary measurements will be calculated:

- **Cell-type counts:** the number of cells assigned to each cell type in a sample.
- **Cell-type percentages:** the proportion of annotated cells represented by each cell type in that sample.

These measurements answer different questions. Counts describe the number of recovered annotated cells, while percentages describe their relative composition.

### 7.1 Calculate cell-type counts per sample

```r
sample_celltype_counts <- paired_annotation %>%
  count(
    patient_id,
    tissue,
    sample,
    cells,
    name = "n_cells"
  ) %>%
  arrange(patient_id, sample, cells)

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

### 7.2 Calculate cell-type percentages

For each sample, the percentage is calculated as:

\[
\text{Cell-type percentage} =
\frac{\text{Number of cells of a given type}}
{\text{Total annotated cells in that sample}}
\times 100
\]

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

### 7.3 Visualize detailed cell-type composition

```r
p_detailed_composition <- ggplot(
  sample_celltype_percentages,
  aes(
    x = sample,
    y = percentage,
    fill = cells
  )
) +
  geom_col(width = 0.85) +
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

**Interpretation**

The stacked bar plot shows the relative contribution of each annotated cell type within each sample.

Look for differences between paired tumour and adjacent-normal samples. Also consider whether the patterns are consistent across the four patients.

The plot is descriptive. It does not establish that a cell type is statistically increased or decreased in tumour tissue.

---

## 8. Compare broad cell-type composition

Detailed cell annotations can contain many related populations. A broader classification can make the overall composition easier to inspect.

For this module, the broad grouping is used as a descriptive summary. It should not replace the original cell-type annotations.

The following code creates broad groups using the existing cell-type labels. The mapping should be reviewed against the biological definitions of the annotations before interpreting the results.

```r
paired_annotation <- paired_annotation %>%
  mutate(
    broad_celltype = case_when(
      str_detect(cells, "Treg|Th1|Th17|Naive Th|CD8|CTL|Cycling T|TNK") ~
        "T cells",

      str_detect(cells, "Macrophage|Mono") ~
        "Monocytes and macrophages",

      str_detect(cells, "NK") ~
        "NK cells",

      str_detect(cells, "B cells|plasma cells") ~
        "B and plasma cells",

      str_detect(cells, "mDC|PDC") ~
        "Dendritic cells",

      str_detect(cells, "Endothelial") ~
        "Endothelial cells",

      str_detect(cells, "Fibroblasts") ~
        "Fibroblasts",

      str_detect(cells, "Pericytes") ~
        "Pericytes",

      str_detect(cells, "Mast") ~
        "Mast cells",

      str_detect(cells, "Epitheial|Tumor") ~
        "Epithelial and tumour cells",

      TRUE ~
        "Other"
    )
  )
```

Check the mapping:

```r
paired_annotation %>%
  distinct(cells, broad_celltype) %>%
  arrange(broad_celltype, cells)
```

This check is important because broad categories are created from the original labels. Review any cell types assigned to `Other` and confirm that the grouping is biologically appropriate.

### 8.1 Calculate broad cell-type counts and percentages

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

### 8.2 Visualize broad composition

```r
p_broad_composition <- ggplot(
  broad_celltype_counts,
  aes(
    x = sample,
    y = percentage,
    fill = broad_celltype
  )
) +
  geom_col(width = 0.85) +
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

**Interpretation**

Broad categories can help identify major differences in the cellular composition of the selected samples.

However, combining cell types can hide important differences between related populations. Detailed and broad summaries should therefore be considered together.

---

## 9. Compare tumour and adjacent-normal samples within patients

The paired design allows the cell-type percentages to be examined within each patient.

This section provides a descriptive comparison. It is not a formal differential abundance analysis.

### 9.1 Prepare paired composition data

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

### 9.2 Create a paired comparison table

```r
paired_comparison <- paired_composition %>%
  select(
    patient_id,
    tissue,
    cells,
    percentage
  ) %>%
  pivot_wider(
    names_from = tissue,
    values_from = percentage
  ) %>%
  mutate(
    difference = Tumour - `Adjacent normal`
  ) %>%
  arrange(cells, patient_id)

paired_comparison
```

The `difference` column represents the tumour percentage minus the adjacent-normal percentage for the same patient and cell type.

Positive values indicate a higher relative percentage in the tumour sample. Negative values indicate a lower relative percentage.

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

### 9.3 Visualize selected paired differences

```r
p_paired_difference <- ggplot(
  paired_comparison,
  aes(
    x = patient_id,
    y = difference,
    group = patient_id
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

This plot helps examine whether the direction of a difference is consistent across patients.

With only four patient pairs, the results should be interpreted as exploratory. Four pairs are not sufficient to support strong generalizable conclusions about prostate cancer.

Formal differential abundance analysis will be addressed in a later module.

---

## 10. Save the analysis objects

Save the main objects so that subsequent modules can reuse the results without repeating the initial screening.

```r
saveRDS(
  annotation,
  file.path(processed_dir, "full_annotation.rds")
)

saveRDS(
  sample_metadata,
  file.path(processed_dir, "sample_metadata.rds")
)

saveRDS(
  paired_annotation,
  file.path(processed_dir, "paired_sample_annotations.rds")
)

saveRDS(
  sample_celltype_percentages,
  file.path(processed_dir, "paired_celltype_percentages.rds")
)

saveRDS(
  broad_celltype_counts,
  file.path(processed_dir, "paired_broad_celltype_composition.rds")
)
```

### Expected project structure

After completing the module, the relevant files should be organized as follows:

```text
modules/
└── module01/
    ├── README.md
    ├── data/
    │   ├── raw/
    │   │   ├── GSE181294_RAW.tar
    │   │   └── GSE181294_scRNAseq.ano.csv.gz
    │   └── processed/
    │       ├── full_annotation.rds
    │       ├── sample_metadata.rds
    │       ├── paired_sample_annotations.rds
    │       ├── paired_celltype_percentages.rds
    │       └── paired_broad_celltype_composition.rds
    └── results/
        ├── tables/
        │   ├── dataset_overview.csv
        │   ├── dataset_group_summary.csv
        │   ├── GSE181294_sample_cell_counts.csv
        │   ├── GSE181294_sample_celltype_counts.csv
        │   ├── GSE181294_sample_celltype_percentages.csv
        │   ├── broad_celltype_counts.csv
        │   └── paired_celltype_comparison.csv
        └── figures/
            ├── sample_cell_counts.png
            ├── detailed_celltype_composition.png
            ├── broad_celltype_composition.png
            └── paired_celltype_difference.png
```

---

## 11. Scientific considerations

Before moving to the next module, consider the following points:

- The annotation table contains pre-existing cell-type labels. This module does not independently validate those labels.
- The sample-level analysis describes the composition of the cells represented in the supplied annotation file.
- Cell recovery is not equivalent to cell abundance in the original tissue.
- Adjacent-normal tissue is not necessarily equivalent to tissue from a healthy individual. It may differ biologically from healthy prostate tissue.
- HP0–HP4 are kept separate from the main matched-pair analysis.
- Four matched patients provide a useful teaching example of paired analysis, but the small number of biological replicates limits statistical inference.
- The cell-type percentages are descriptive and should not be interpreted as formal differential abundance results.
- The supplied expression data and annotation data have different purposes. The annotation table alone cannot be used to reproduce gene-expression quality control.

---

## 12. Exercises

1. Inspect the complete annotation table. Which columns describe individual cells, and which identify the sample of origin?
2. Confirm the number of cells, samples and annotated cell types in the complete dataset.
3. Identify all samples that have both tumour and adjacent-normal tissue.
4. Explain why PCA17, PCA19, PCA20 and PCA22 were selected for the main practical analysis.
5. Compare the total number of cells recovered from the tumour and adjacent-normal samples for each patient.
6. Which cell types show the largest differences in percentage between tumour and adjacent-normal samples?
7. Are the observed differences consistent across all four patients?
8. Compare detailed and broad cell-type composition plots. What information is lost when several cell types are combined?
9. Explain why cell-type percentages are calculated separately within each sample.
10. Explain why the results cannot be considered a formal differential abundance analysis.

**Completion criteria:** the eight matched samples should be identified and validated, the sample-level cell counts and cell-type composition tables should be generated, and the figures should be saved in the results directory.

---

## References

- Hirz T. et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*. Nature Communications, 14, 663.
- [GEO: GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)
