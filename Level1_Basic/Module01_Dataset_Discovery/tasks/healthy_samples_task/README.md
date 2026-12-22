# Module 01 — Student Task: Screening the HP-labelled Samples

## Task overview

In the main Module 01 practical, the GSE181294 dataset was screened and four matched tumour–adjacent-normal patient pairs were selected for the main analysis.

This task uses the same dataset but focuses on a separate group: the five samples labelled HP0–HP4.

The purpose is to apply the same dataset-screening and cell-type composition workflow to another sample group, independently of the main tumour–adjacent-normal analysis.

**Do not include these samples in the eight-sample matched-pair analysis.**

## 1. Biological context

The complete GSE181294 annotation dataset includes five samples labelled:

- HP0
- HP1
- HP2
- HP3
- HP4

These samples form a separate group in this practical.

The HP label should not automatically be interpreted as proof that the samples represent untreated, healthy volunteers. Review the original study and sample metadata before making biological assumptions about their status.

Reference:

- [GEO: GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)
- Hirz T. et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*. Nature Communications, 14, 663.

## 2. Task objectives

Apply the analysis workflow from the main Module 01 practical to HP0–HP4.

The task should answer the following questions:

1. How many annotated cells are present in each HP sample?
2. How many different cell types are represented?
3. Which cell types are most abundant in each sample?
4. How similar or different are the cell-type compositions across the five samples?
5. Are there cell types that are present in one sample but absent or rare in others?
6. Do the five samples show similar overall cellular composition?
7. What limitations should be considered when interpreting these results?

## 3. Load the annotation data

Use the annotation table downloaded in the main Module 01 practical.

```r
library(tidyverse)
library(ggplot2)
library(scales)

annotation_file <- file.path(
  "data",
  "raw",
  "GSE181294_scRNAseq.ano.csv.gz"
)

annotation <- readr::read_csv(
  annotation_file,
  show_col_types = FALSE
)

dim(annotation)
head(annotation)
```

If the file is stored in a different location in your project, update `annotation_file` accordingly.

## 4. Select the HP samples

```r
hp_samples <- c(
  "HP0",
  "HP1",
  "HP2",
  "HP3",
  "HP4"
)

hp_annotation <- annotation %>%
  filter(sample %in% hp_samples)

dim(hp_annotation)

sort(unique(hp_annotation$sample))
```

Confirm that all five samples are present.

```r
stopifnot(
  setequal(
    unique(hp_annotation$sample),
    hp_samples
  )
)
```

## 5. Examine sample-level cell numbers

Calculate the number of annotated cells in each sample.

```r
hp_cell_counts <- hp_annotation %>%
  count(
    sample,
    name = "n_cells"
  ) %>%
  arrange(sample)

hp_cell_counts
```

Create a bar plot:

```r
p_hp_counts <- ggplot(
  hp_cell_counts,
  aes(
    x = sample,
    y = n_cells,
    fill = sample
  )
) +
  geom_col(show.legend = FALSE) +
  labs(
    title = "Annotated cell numbers in HP samples",
    x = "Sample",
    y = "Number of cells"
  ) +
  theme_classic()

p_hp_counts
```

**Questions**

- Which sample contains the largest number of annotated cells?
- Which sample contains the smallest number?
- How large is the difference in cell recovery between samples?
- Can these differences be interpreted as differences in the original tissue cell abundance?

## 6. Examine the cell types

Identify the cell types represented in the HP samples.

```r
hp_celltype_summary <- hp_annotation %>%
  count(
    sample,
    cells,
    name = "n_cells"
  ) %>%
  arrange(sample, desc(n_cells))

hp_celltype_summary
```

How many distinct cell types are represented?

```r
n_distinct(hp_annotation$cells)
```

Create a table showing the number of distinct cell types in each sample.

```r
hp_celltype_richness <- hp_annotation %>%
  group_by(sample) %>%
  summarise(
    n_celltypes = n_distinct(cells),
    n_cells = n(),
    .groups = "drop"
  )

hp_celltype_richness
```

**Questions**

- Do all five samples contain the same number of annotated cell types?
- Which cell types are consistently represented?
- Are there cell types detected in only one or two samples?

## 7. Calculate cell-type percentages

Calculate the percentage of each cell type within its sample.

```r
hp_celltype_percentages <- hp_celltype_summary %>%
  group_by(sample) %>%
  mutate(
    total_cells = sum(n_cells),
    percentage = 100 * n_cells / total_cells
  ) %>%
  ungroup()

hp_celltype_percentages
```

Check that the percentages sum to approximately 100% within each sample.

```r
hp_celltype_percentages %>%
  group_by(sample) %>%
  summarise(
    total_percentage = sum(percentage),
    .groups = "drop"
  )
```

Create a detailed composition plot.

```r
p_hp_composition <- ggplot(
  hp_celltype_percentages,
  aes(
    x = sample,
    y = percentage,
    fill = cells
  )
) +
  geom_col() +
  labs(
    title = "Cell-type composition across HP samples",
    x = "Sample",
    y = "Cells within sample (%)",
    fill = "Cell type"
  ) +
  theme_classic() +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    )
  )

p_hp_composition
```

**Questions**

- Which cell types contribute most to each sample?
- Are the dominant cell types similar across the five samples?
- Are differences in cell-type percentages accompanied by differences in total cell numbers?
- Why is it important to calculate percentages separately for each sample?

## 8. Compare cell-type composition across HP samples

Create a heatmap to compare the relative composition of cell types.

```r
hp_composition_matrix <- hp_celltype_percentages %>%
  select(
    sample,
    cells,
    percentage
  ) %>%
  pivot_wider(
    names_from = sample,
    values_from = percentage,
    values_fill = 0
  )

hp_composition_matrix
```

Prepare the matrix for visualization.

```r
hp_heatmap_data <- hp_composition_matrix %>%
  pivot_longer(
    cols = all_of(hp_samples),
    names_to = "sample",
    values_to = "percentage"
  )
```

Generate the heatmap.

```r
p_hp_heatmap <- ggplot(
  hp_heatmap_data,
  aes(
    x = sample,
    y = cells,
    fill = percentage
  )
) +
  geom_tile() +
  scale_fill_viridis_c(
    name = "Percentage"
  ) +
  labs(
    title = "Cell-type composition heatmap of HP samples",
    x = "Sample",
    y = "Cell type"
  ) +
  theme_classic()

p_hp_heatmap
```

**Interpretation**

The heatmap provides an overview of the distribution of annotated cell types across the five samples.

Consider whether the samples show broadly similar composition or whether some samples have distinct patterns.

A difference in percentage does not necessarily indicate a biologically meaningful difference. It may also reflect sampling, cell recovery, annotation or other technical factors.

## 9. Compare the HP samples with the main cohort

As an additional exercise, compare the HP samples with the eight selected tumour–adjacent-normal samples.

Use the existing sample metadata and composition tables from the main practical.

The comparison should be descriptive and should clearly distinguish:

- HP-labelled samples
- Adjacent-normal samples
- Tumour samples

Do not treat HP-labelled samples as interchangeable with adjacent-normal tissue.

Consider the following questions:

1. Are the dominant cell types similar across the three groups?
2. Which cell types show visibly different relative percentages?
3. Are differences consistent across individual samples?
4. What additional biological and clinical information would be needed before interpreting these patterns?

## 10. Save your results

Save the tables and figures generated in this task.

```r
hp_table_dir <- file.path(
  "results",
  "healthy_samples",
  "tables"
)

hp_figure_dir <- file.path(
  "results",
  "healthy_samples",
  "figures"
)

dir.create(
  hp_table_dir,
  recursive = TRUE,
  showWarnings = FALSE
)

dir.create(
  hp_figure_dir,
  recursive = TRUE,
  showWarnings = FALSE
)

write_csv(
  hp_cell_counts,
  file.path(hp_table_dir, "HP_sample_cell_counts.csv")
)

write_csv(
  hp_celltype_summary,
  file.path(hp_table_dir, "HP_sample_celltype_counts.csv")
)

write_csv(
  hp_celltype_percentages,
  file.path(hp_table_dir, "HP_sample_celltype_percentages.csv")
)

write_csv(
  hp_celltype_richness,
  file.path(hp_table_dir, "HP_sample_celltype_richness.csv")
)

saveRDS(
  hp_annotation,
  file.path(hp_table_dir, "HP_sample_annotations.rds")
)

ggsave(
  file.path(hp_figure_dir, "HP_sample_cell_counts.png"),
  p_hp_counts,
  width = 7,
  height = 5,
  dpi = 300
)

ggsave(
  file.path(hp_figure_dir, "HP_celltype_composition.png"),
  p_hp_composition,
  width = 10,
  height = 7,
  dpi = 300
)

ggsave(
  file.path(hp_figure_dir, "HP_celltype_heatmap.png"),
  p_hp_heatmap,
  width = 9,
  height = 8,
  dpi = 300
)
```

## 11. Submission requirements

Submit the following:

1. A table containing the number of cells in each HP sample.
2. A table containing cell-type counts for each sample.
3. A table containing cell-type percentages for each sample.
4. A table summarizing the number of cell types in each sample.
5. A bar plot showing cell numbers across samples.
6. A stacked bar plot showing cell-type composition.
7. A heatmap comparing cell-type composition across the five samples.
8. A short written interpretation of the results.

## 12. Final discussion

In your interpretation, distinguish between observations and biological conclusions.

The annotation table describes cells recovered and classified in the supplied dataset. It does not directly measure the original abundance of cell populations in the prostate tissue.

The HP-labelled samples should therefore be described according to their available study labels. Avoid assuming that they are equivalent to untreated healthy controls without checking the original study information.

The purpose of this task is to practise independent dataset screening, sample-level summaries and interpretation of cell-type composition—not to establish statistically significant differences between healthy and tumour tissue.