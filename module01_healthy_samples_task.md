# Module 01 — Student Task: Exploring the HP-Labelled Samples

## Task overview

In the guided part of Module 01, the analysis focused on four patient-matched pairs of adjacent-normal and tumour samples. This task applies a similar dataset-inspection and descriptive-composition workflow to the HP-labelled samples in GSE181294.

The purpose is to practice identifying sample groups, inspecting cell annotations, summarizing cell counts and describing cell-type composition. This is an independent exercise: complete the analysis and document your decisions.

**Important:** Do not assume that the HP label means a healthy control. Consult the original GEO record, publication and sample metadata to establish what these samples represent before assigning a biological interpretation.

## Dataset

Use the annotation file downloaded in Module 01:

`data/raw/GSE181294_scRNAseq.ano.csv.gz`

If you have not completed the download step, follow Sections 1–3 of `module01.md`.

## Part 1. Identify the HP-labelled samples

1. List all unique sample identifiers in the annotation table.
2. Identify the samples whose identifiers begin with `HP`.
3. Count the number of cells represented for each HP-labelled sample.
4. Check whether all HP-labelled samples have the same naming pattern.
5. Consult the original study metadata and record what the HP label represents.

Create a table with at least these columns:

- sample identifier;
- number of annotated cells;
- interpretation of the sample category, based on the original metadata.

## Part 2. Create a subset

Create a data frame containing only the HP-labelled samples.

```r
hp_samples <- sort(
  unique(annotation$sample[
    grepl("^HP", annotation$sample)
  ])
)

hp_annotation <- annotation[
  annotation$sample %in% hp_samples,
  ,
  drop = FALSE
]

hp_samples
table(hp_annotation$sample)
```

Check that the subset contains only the intended samples.

## Part 3. Summarize cell counts

Calculate the number of cells in each HP-labelled sample.

Then calculate the number of cells in each sample for every annotated cell type.

Save the results as:

- `results/tables/module01_hp_sample_cell_counts.csv`
- `results/tables/module01_hp_sample_celltype_counts.csv`

## Part 4. Calculate cell-type composition

For each HP-labelled sample:

1. Calculate the total number of annotated cells.
2. Calculate the percentage represented by each cell type.
3. Confirm that the percentages sum to approximately 100% within each sample.
4. Save the composition table as `results/tables/module01_hp_sample_celltype_composition.csv`.

Use the same denominator logic as the guided module: each cell-type count is divided by the total annotated cells in its own sample.

## Part 5. Visualize the results

Create a stacked bar plot showing the cell-type composition of the HP-labelled samples.

Save the figure as:

`results/figures/module01_hp_celltype_composition.png`

Make sure that:

- each bar represents one sample;
- the y-axis shows percentages;
- the legend identifies the cell types;
- sample labels are readable; and
- the figure has a descriptive title.

## Part 6. Interpret and compare

Write a short interpretation addressing the following questions:

1. How many HP-labelled samples are present?
2. How many annotated cells are represented in each sample?
3. Which cell types are most abundant in each sample?
4. How similar or different are the cell-type composition profiles across HP-labelled samples?
5. Do the samples appear comparable in their cell-type composition?
6. What biological interpretation is supported by the original study metadata?
7. What limitations should be considered when comparing these samples with the tumour and adjacent-normal samples from the guided analysis?

Do not assume that a cell type is absent from the tissue merely because it is not represented in the annotation table. Do not treat recovered cell percentages as direct measurements of original tissue abundance.

## Part 7. Compare with the guided analysis

Using the output from `module01.md`, compare the HP-labelled sample profiles with the eight selected tumour and adjacent-normal samples.

Your comparison should be descriptive. Consider:

- whether the same broad cell types are represented;
- whether the relative proportions appear similar or different;
- whether sample-to-sample variability is substantial; and
- whether differences could reflect biological, technical or sampling factors.

Do not pool all cells from one condition and treat individual cells as independent biological replicates. Cells are nested within samples, and the biological sample—not each individual cell—is the relevant independent unit for most group-level comparisons.

## Required deliverables

Submit:

1. An R script containing the complete analysis.
2. The three CSV tables listed above.
3. The stacked bar plot.
4. A short written interpretation answering Part 6 and Part 7.
5. A brief note explaining how the original study metadata informed your interpretation of the HP label.

## Suggested output structure

```text
results/
├── figures/
│   └── module01_hp_celltype_composition.png
└── tables/
    ├── module01_hp_sample_cell_counts.csv
    ├── module01_hp_sample_celltype_counts.csv
    └── module01_hp_sample_celltype_composition.csv
```
