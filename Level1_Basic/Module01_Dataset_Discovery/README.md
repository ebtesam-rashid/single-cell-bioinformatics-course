# Task 01 — Screening the HP Samples

## Objective

In the main practical, we screened eight prostate cancer samples representing four matched tumour–adjacent-normal pairs.

For this task, you will apply the same screening workflow to the five additional HP-labelled samples (HP0–HP4) available in the GSE181294 dataset.

The purpose is to independently inspect these samples, assess their expression matrices, prepare sample-level metadata, and examine their annotated cell-type composition.

## 1. Select the HP samples

The five samples are:

- HP0
- HP1
- HP2
- HP3
- HP4

These samples are separate from the PCA tumour–adjacent-normal pairs used in the main practical.

**Important:** Do not combine the HP samples with the eight PCA samples. Analyze them as a separate group. Also, do not automatically interpret the HP label as confirmation that every sample represents an untreated healthy control. Consider the study's sample information when interpreting the results.

## 2. Download the required data

Use the same data sources and download links described in Section 3 of the main practical.

You do not need to download the datasets again if you have already downloaded them.

Make sure the raw count matrices and cell annotation file are available in:

- `data/raw/`

The normalized count matrices should remain in:

- `data/normalized/`

## 3. Repeat the expression-data screening

Using the RDS file containing the sample-specific expression matrices, perform the following steps:

1. Load the RDS file into R.
2. Inspect the object class, structure, and number of available samples.
3. Identify the five HP samples.
4. Extract the expression matrices for HP0–HP4.
5. Check the number of genes and cells in each sample.
6. Verify that the gene identifiers are consistent and appear in the same order across all five matrices.
7. Combine the five expression matrices into one sparse matrix.
8. Prepare a cell-level metadata table containing the cell identifiers and their corresponding sample names.
9. Save the combined expression matrix and metadata.

Use the same approach demonstrated in Sections 4.1–4.7 of the main practical, adapting the sample selection to HP0–HP4.

## 4. Inspect and match the cell annotations

Load the authors' cell annotation file and:

1. Inspect its structure and available columns.
2. Identify the annotations corresponding to HP0–HP4.
3. Extract the annotations for these five samples.
4. Compare the annotated cell identifiers with the cell identifiers in your combined expression matrix.
5. Check for unmatched and duplicated cell identifiers.
6. Confirm the number of annotated cells available for each sample.

Do not assume that every cell in the expression matrices necessarily has a corresponding annotation.

## 5. Examine cell-type composition

Repeat the sample-level cell-type composition analysis from the main practical.

Calculate:

- The number of cells assigned to each annotated cell type in each sample.
- The total number of annotated cells in each sample.
- The percentage of each cell type within each sample.

Create a stacked bar plot showing the relative cell-type composition across HP0–HP4.

Save the composition table in `results/tables/` and the figure in `results/figures/`.

## 6. Save your prepared data

Save the following outputs:

- Combined raw count matrix for HP0–HP4.
- Cell-level metadata.
- Selected cell annotations.
- Cell-type composition table.
- Cell-type composition figure.

Use descriptive filenames that distinguish these outputs from those generated for the eight PCA samples.

## Expected outcome

By completing this task, you should have independently applied the expression-data screening and sample-level analysis workflow to a second group of samples.

You should be able to compare the sample-level cell-type composition patterns across HP0–HP4 and identify differences between individual samples.

Remember that this is a descriptive analysis. Differences in cell-type percentages do not establish statistically significant differences in cell abundance.

Save your analysis as an R Markdown (.Rmd) file so that your code, results, and figures are documented together and can be reproduced later.
