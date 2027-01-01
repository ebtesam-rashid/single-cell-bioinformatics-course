# Module 01 — Dataset Discovery, Screening and Sample-Level Analysis

## Module objectives

This module introduces the first stage of a single-cell RNA-seq analysis workflow: finding a suitable public dataset, understanding its study design and data structure, screening its samples, and performing an initial sample-level analysis.

The practical uses the human prostate cancer single-cell RNA-seq dataset **GSE181294**. The main analysis focuses on four patients for whom both tumour and adjacent-normal samples are available. This provides eight samples representing four matched patient pairs.

By the end of this module, students should be able to:

1. Identify and retrieve a public single-cell RNA-seq dataset using a research paper and GEO.
2. Distinguish between gene-expression data and cell annotation metadata.
3. Inspect an annotation table and assess its structure and completeness.
4. Understand sample identifiers and the study design.
5. Identify and validate matched tumour–adjacent-normal samples.
6. Calculate sample-level cell counts and cell-type composition.
7. Generate descriptive visualizations and compare matched samples.
8. Organize and save analysis outputs for subsequent modules.

---

## 1. Study Background and Dataset Overview

The dataset comes from the following study:

Hirz T. et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*. Nature Communications, 14, 663.

- **GEO accession:** [GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)
- **Organism:** *Homo sapiens*
- **Technology:** 10x Genomics single-cell RNA sequencing
- **Tissue:** Human prostate tissue

The complete annotation dataset contains 165,159 cells from 37 samples, with 31 annotated cell types.

### 1.1 Study design and sample selection

The dataset includes prostate tumour samples, adjacent-normal tissues and five additional samples labelled HP0–HP4.

The main practical will focus on four patients with both tumour and adjacent-normal samples:

| Patient | Adjacent-normal sample | Tumour sample |
|---|---|---|
| PCA17 | SCG-PCA17-N-LG | SCG-PCA17-T-LG |
| PCA19 | SCG-PCA19-N-HG | SCG-PCA19-T-HG |
| PCA20 | SCG-PCA20-N-LG | SCG-PCA20-T-LG |
| PCA22 | SCG-PCA22-N-HG | SCG-PCA22-T-HG |

This gives us eight samples representing four matched tumour–adjacent-normal pairs.

**Why use matched samples?**

Tumour and adjacent-normal samples from the same patient allow comparisons within individuals. This helps reduce some variation associated with differences between patients.

The four patients represent four biological pairs, not eight independent patients.

The HP0–HP4 samples are reserved for a separate task. They should not automatically be treated as healthy controls or considered equivalent to adjacent-normal tissue without examining their study and clinical information.

Adjacent-normal tissue is also not necessarily equivalent to tissue from a healthy individual.

### 1.2 Available data files

Two supplementary files are relevant to this practical:

| File | Description | Purpose |
|---|---|---|
| `GSE181294_RAW.tar` | Archive containing supplementary expression-data files | Provides access to the gene-expression data |
| `GSE181294_scRNAseq.ano.csv.gz` | Cell annotation table | Used for sample screening and cell-type composition analysis |

The annotation file contains one row per annotated cell, including its cell identifier, assigned cell type and sample of origin.

**Important distinction:** the annotation table is not a gene-expression count matrix. It describes cells and their assigned annotations. The expression files are separate and will be used in subsequent modules for expression-based analysis.

---

## 2. Dataset Download and File Organization

### 2.1 Download the supplementary files

Open the [GEO record for GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294).

1. Navigate to the **Supplementary files** section.
2. Locate the annotation file and the expression archive described above.
3. Download both files to your computer.
4. Keep the original downloaded files unchanged.

The expression archive may contain files for multiple samples. We will inspect its contents before deciding which expression files are relevant to the selected samples.

### 2.2 Create the project directories

Work inside the Module 01 directory in the course repository.

Create the following directory structure:

```text
Module01_Dataset_Discovery/
├── README.md
├── data/
│   ├── raw/
│   └── processed/
└── results/
    ├── tables/
    └── figures/
```

Place the two downloaded files in `data/raw/`.

The `raw/` directory contains the original downloaded data. The `processed/` directory will contain derived analysis objects, while tables and figures will be saved separately under `results/`.

### 2.3 Prepare the R environment

Install the required packages if they are not already available, then load them.

```r
required_packages <- c(
  "tidyverse",
  "scales"
)

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg)
  }
}

library(tidyverse)
library(scales)
```

Create the project directories:

```r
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

Check that the downloaded files are present:

```r
list.files(raw_dir)
```

### 2.4 Inspect the expression archive

Before extracting the expression archive, inspect its contents.

```r
expression_archive <- file.path(
  raw_dir,
  "GSE181294_RAW.tar"
)

archive_contents <- untar(
  expression_archive,
  list = TRUE
)

head(archive_contents, 20)

length(archive_contents)
```

The `list = TRUE` argument displays the archive contents without extracting them.

You can also inspect the file extensions:

```r
tools::file_ext(archive_contents) %>%
  table()
```

This initial inspection helps establish how the expression data are organized. Do not assume the file format or sample naming convention before examining the archive.

The expression archive is retained for subsequent modules. The sample-level composition analysis in this module will use the annotation table.

---

## 3. Read and Inspect the Annotation Data

### 3.1 Import the annotation table

Read the downloaded annotation file:

```r
annotation_file <- file.path(
  raw_dir,
  "GSE181294_scRNAseq.ano.csv.gz"
)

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

The annotation table contains three columns:

- Cell identifier
- `cells`: annotated cell type
- `sample`: sample identifier

The first column may have an automatically generated name because the original file contains an unnamed column header.

### 3.2 Examine the dataset dimensions

```r
n_cells <- nrow(annotation)
n_columns <- ncol(annotation)

n_cells
n_columns
```

The complete annotation table contains 165,159 rows, corresponding to annotated cells, and three columns.

Each row represents one cell. Therefore, the number of rows corresponds to the number of annotated cells represented in this file.

### 3.3 Check missing values

Check for missing values across the annotation table:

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

Pay particular attention to missing sample and cell-type annotations:

```r
annotation %>%
  summarise(
    missing_sample = sum(is.na(sample)),
    missing_celltype = sum(is.na(cells))
  )
```

Missing annotations can affect sample-level cell counts and cell-type composition. Investigate any missing values rather than silently ignoring them.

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

Save an initial dataset overview:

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

## 4. Understand the Sample Identifiers and Study Groups

Sample identifiers contain information about the patient, tissue type and, in some cases, tumour grade.

For example:

`SCG-PCA17-N-LG`

| Component | Meaning |
|---|---|
| SCG | Study sample prefix |
| PCA17 | Patient identifier |
| N | Adjacent-normal tissue |
| LG | Grade label encoded in the sample identifier |

Another example is `SCG-PCA19-T-HG`, where `T` indicates tumour tissue and `HG` is the encoded grade label.

These characteristics are inferred from the sample identifiers. They should be checked against the GEO record and original study rather than treated as independently verified clinical metadata. In particular, a grade label in an adjacent-normal sample identifier should not be interpreted as a grade assigned to normal tissue.

### 4.1 Create sample-level metadata

Extract the patient identifier and tissue group from the sample names:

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

    grade_label = case_when(
      str_detect(sample, "-LG$") ~ "LG",
      str_detect(sample, "-HG$") ~ "HG",
      TRUE ~ NA_character_
    )
  )

print(sample_metadata, n = Inf)
```

This creates a separate metadata table with one row per sample.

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

The expected group-level cell totals are:

| Group | Cells |
|---|---:|
| Adjacent normal | 69,790 |
| Tumour | 69,760 |
| HP-labelled | 25,609 |
| **Total** | **165,159** |

These values describe the cells represented in the annotation table. They do not indicate that the groups contain equal numbers of samples.

Save the group summary:

```r
write_csv(
  group_summary,
  file.path(table_dir, "dataset_group_summary.csv")
)
```

---

## 5. Select the Four Matched Patient Pairs

### 5.1 Define the selected patients and samples

The main practical uses four patients:

```r
selected_patients <- c(
  "PCA17",
  "PCA19",
  "PCA20",
  "PCA22"
)
```

Define the corresponding eight samples:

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

Before filtering the annotation table, confirm that each selected patient has both tissue types.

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

This validation helps prevent accidental inclusion of incomplete patient pairs.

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
| **Total** | **53,302** |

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

## 6. Analyse Cell Numbers Across the Eight Samples

The number of cells recovered from each sample is an important initial screening measure.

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

Compare cell recovery between tumour and adjacent-normal samples from the same patient. Also examine variation between patients.

Differences in recovered cell numbers can reflect tissue processing, dissociation efficiency, capture efficiency and other technical or biological factors. Cell recovery should not be interpreted as the abundance of a cell type in the original tissue.

---

## 7. Analyse Cell-Type Composition

The annotation table assigns each cell to a cell type. This allows the distribution of annotated cell types to be summarized across samples.

Two complementary measurements will be calculated:

- **Cell-type counts:** the number of cells assigned to each cell type in a sample.
- **Cell-type percentages:** the proportion of annotated cells represented by each cell type in that sample.

Counts describe the number of recovered annotated cells, while percentages describe their relative composition.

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

For example, a sample with twice as many recovered cells may also have twice as many cells of a particular type, even when the relative proportions are identical.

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

The stacked bar plot shows the relative contribution of each annotated cell type within each sample.

Compare paired tumour and adjacent-normal samples and examine whether the observed patterns are consistent across the four patients.

The plot is descriptive. It does not establish that a cell type is statistically increased or decreased in tumour tissue.

---

## 8. Compare Broad Cell-Type Composition

Detailed cell annotations can contain many related populations. A broader classification can make the overall composition easier to inspect.

Broad grouping is a simplified representation of the original annotations. It should not replace the original cell-type labels or be used without checking the biological meaning of each group.

### 8.1 Create a broad cell-type mapping

First, inspect the available cell-type labels:

```r
sort(unique(paired_annotation$cells))
```

Create a mapping table that assigns each original annotation to an appropriate broad category. The mapping should be based on the actual cell-type labels and their biological definitions, rather than relying on broad text-matching rules.

For example, the mapping table should have two columns:

| Original cell type | Broad cell type |
|---|---|
| Original annotation 1 | Broad category |
| Original annotation 2 | Broad category |
| Original annotation 3 | Broad category |

Complete this mapping using the labels present in the dataset. Review the assignments before proceeding.

Once the mapping has been prepared as `celltype_mapping`, with columns named `cells` and `broad_celltype`, add it to the selected annotation data:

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
  distinct(cells, broad_celltype) %>%
  arrange(broad_celltype, cells)
```

Check whether any original cell types remain unassigned:

```r
paired_annotation %>%
  filter(is.na(broad_celltype)) %>%
  distinct(cells)
```

All original cell types should be reviewed before interpreting the broad groups.

### 8.2 Calculate broad cell-type counts and percentages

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

### 8.3 Visualize broad composition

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

Broad categories can help identify major differences in the cellular composition of the selected samples. However, combining cell types can hide important differences between related populations. Detailed and broad summaries should therefore be considered together.

---

## 9. Compare Tumour and Adjacent-Normal Samples Within Patients

The paired design allows cell-type percentages to be examined within each patient.

This section provides a descriptive comparison. Formal differential abundance analysis will be addressed in a later module.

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

### 9.2 Prepare complete patient–tissue–cell-type combinations

Some cell types may not be observed in every sample. Before comparing paired percentages, create all combinations of the selected patients, tissue groups and cell types.

An unobserved cell type in a sample will receive a count of zero. This means that no cells with that annotation were observed in the supplied data; it does not prove that the cell type is biologically absent from the original tissue.

```r
complete_celltype_counts <- sample_celltype_counts %>%
  complete(
    patient_id,
    tissue,
    cells,
    fill = list(n_cells = 0)
  ) %>%
  group_by(patient_id, tissue) %>%
  mutate(
    total_cells = sum(n_cells),
    percentage = 100 * n_cells / total_cells
  ) %>%
  ungroup()
```

### 9.3 Create a paired comparison table

```r
paired_comparison <- complete_celltype_counts %>%
  select(
    patient_id,
    tissue,
    cells,
    percentage
  ) %>%
  pivot_wider(
    names_from = tissue,
    values_from = percentage,
    values_fill = 0
  ) %>%
  mutate(
    difference = Tumour - `Adjacent normal`
  ) %>%
  arrange(cells, patient_id)

paired_comparison
```

The `difference` column represents the tumour percentage minus the adjacent-normal percentage for the same patient and cell type.

- Positive values indicate a higher relative percentage in the tumour sample.
- Negative values indicate a lower relative percentage in the tumour sample.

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

### 9.4 Visualize paired differences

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
  geom_point(size = 2) +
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

This plot helps examine whether the direction of a difference is consistent across patients.

With only four patient pairs, the results should be interpreted as exploratory. They are not sufficient to support strong generalizable conclusions about prostate cancer.

Formal differential abundance analysis will be addressed in Level 2.

---

## 10. Save the Analysis Objects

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
Module01_Dataset_Discovery/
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

## 11. Scientific Considerations

Keep the following points in mind when interpreting the results:

- The annotation table contains pre-existing cell-type labels. This module does not independently validate those labels.
- The sample-level analysis describes the composition of the cells represented in the supplied annotation file.
- Cell recovery is not equivalent to cell abundance in the original tissue.
- Adjacent-normal tissue is not necessarily equivalent to tissue from a healthy individual.
- HP0–HP4 are reserved for a separate task and are not included in the main matched-pair analysis.
- Four matched patients provide a useful teaching example of paired analysis, but the small number of biological replicates limits statistical inference.
- Cell-type percentages are descriptive and should not be interpreted as formal differential abundance results.
- The annotation table cannot be used to reproduce gene-expression quality control. Expression-based quality control requires the corresponding expression data.

---

## 12. Exercises

1. Inspect the complete annotation table and identify the information represented by each column.
2. Confirm the number of annotated cells, samples and cell types in the complete dataset.
3. Identify the samples that have both tumour and adjacent-normal tissue.
4. Validate the four selected patient pairs.
5. Compare the total number of cells recovered from tumour and adjacent-normal samples for each patient.
6. Identify cell types with the largest differences in percentage between paired samples.
7. Examine whether the direction of these differences is consistent across the four patients.
8. Compare the detailed and broad cell-type composition plots. Identify information that is lost when cell types are combined.
9. Explain why cell-type percentages are calculated separately within each sample.
10. Explain why these descriptive comparisons cannot be considered a formal differential abundance analysis.

**Completion criteria:** the eight matched samples are identified and validated; sample-level cell counts and cell-type composition tables are generated; and the figures are saved in the results directory.

---

## References

- Hirz T. et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*. Nature Communications, 14, 663.
- [GEO: GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)
