# Comprehensive Single-Cell RNA-seq Bioinformatics Course

A practical, research-oriented course covering the complete single-cell RNA sequencing analysis workflow using **R and Seurat**.

The course combines computational practice with biological interpretation, statistical reasoning and critical evaluation of published single-cell datasets. Each module introduces the concepts behind an analysis step, explains why it is performed, and guides students through its implementation using real research data.

---

# Course Structure

The course is organized into two progressive levels, moving from the fundamentals of single-cell RNA-seq analysis to advanced analytical approaches and an integrated research project.

<div align="center">

### <span style="color:#2563EB">LEVEL 1 — BASIC</span>

*Foundations of single-cell RNA-seq analysis*

<table>
<tr>
<td align="center" style="border:1px solid #2563EB; padding:12px;"><strong>01</strong><br>Dataset Discovery,<br>Screening & Loading</td>
<td align="center" style="border:1px solid #2563EB; padding:12px;"><strong>02</strong><br>Quality Control</td>
<td align="center" style="border:1px solid #2563EB; padding:12px;"><strong>03</strong><br>Normalization &<br>Feature Selection</td>
</tr>
<tr>
<td align="center" style="border:1px solid #2563EB; padding:12px;"><strong>04</strong><br>Data Integration &<br>Batch Correction</td>
<td align="center" style="border:1px solid #2563EB; padding:12px;"><strong>05</strong><br>Dimensionality Reduction<br>& Clustering</td>
<td align="center" style="border:1px solid #2563EB; padding:12px;"><strong>06</strong><br>Cell Annotation &<br>Interpretation</td>
</tr>
</table>

↓

### <span style="color:#7C3AED">LEVEL 2 — ADVANCED</span>

*Advanced analytical methods and biological interpretation*

<table>
<tr>
<td align="center" style="border:1px solid #7C3AED; padding:12px;"><strong>07</strong><br>Differential<br>Expression Analysis</td>
<td align="center" style="border:1px solid #7C3AED; padding:12px;"><strong>08</strong><br>Pseudobulk<br>Analysis</td>
<td align="center" style="border:1px solid #7C3AED; padding:12px;"><strong>09</strong><br>Differential<br>Abundance</td>
<td align="center" style="border:1px solid #7C3AED; padding:12px;"><strong>10</strong><br>Trajectory &<br>Pseudotime</td>
</tr>
<tr>
<td align="center" style="border:1px solid #7C3AED; padding:12px;"><strong>11</strong><br>Cell–Cell<br>Communication</td>
<td align="center" style="border:1px solid #7C3AED; padding:12px;"><strong>12</strong><br>Tumour-Specific &<br>Genomic Applications</td>
<td align="center" style="border:1px solid #7C3AED; padding:12px;"><strong>13</strong><br>Functional &<br>Pathway Analysis</td>
<td align="center" style="border:1px solid #7C3AED; padding:12px;"><strong>14</strong><br><strong>FINAL RESEARCH PROJECT</strong></td>
</tr>
</table>

</div>

The modules are designed to build on one another. The course structure may be refined as additional practical analyses and teaching materials are developed.

---

# Course Outline

## Level 1 — Basic

| Module | Topic | Description | Materials |
|---|---|---|---|
| 01 | Dataset Discovery, Screening and Loading | Finding public datasets, understanding study design, downloading data, inspecting metadata, screening samples and preparing the selected dataset for analysis. | [Module 01](module01.md) · [Healthy Samples Task](module01_healthy_samples_task.md) |
| 02 | Quality Control | Understanding cell-level quality metrics, identifying low-quality cells, selecting filtering thresholds and evaluating the effects of filtering. | To be developed |
| 03 | Normalization and Feature Selection | Understanding expression normalization, data transformation, highly variable genes and the principles behind feature selection. | To be developed |
| 04 | Data Integration and Batch Correction | Understanding technical variation, integration strategies, batch correction and evaluation of integrated datasets. | To be developed |
| 05 | Dimensionality Reduction and Clustering | Principal component analysis, UMAP, nearest-neighbour graphs, clustering algorithms and resolution selection. | To be developed |
| 06 | Cell Annotation and Interpretation | Marker genes, cluster-level marker analysis, reference-based annotation and biological interpretation of cell populations. | To be developed |

## Level 2 — Advanced

| Module | Topic | Description | Materials |
|---|---|---|---|
| 07 | Differential Expression Analysis | Identifying differentially expressed genes and understanding statistical testing, fold changes and multiple-testing correction. | To be developed |
| 08 | Pseudobulk Analysis | Aggregating single-cell counts at the sample level and performing differential expression analysis while accounting for biological replicates. | To be developed |
| 09 | Differential Abundance Analysis | Comparing cell population proportions across biological conditions and understanding sample-level abundance analysis. | To be developed |
| 10 | Trajectory and Pseudotime Analysis | Investigating cellular differentiation, developmental trajectories and changes in gene expression along inferred cellular states. | To be developed |
| 11 | Cell–Cell Communication | Exploring potential cell–cell interactions, ligand–receptor analysis and communication networks within the tissue microenvironment. | To be developed |
| 12 | Tumour-Specific and Genomic Applications | Exploring tumour-associated cell populations, genomic alterations, malignant cell identification and cancer-specific single-cell applications. | To be developed |
| 13 | Functional and Pathway Analysis | Interpreting gene lists using functional enrichment, Gene Ontology, pathway databases and biological networks. | To be developed |
| 14 | Final Research Project | Applying the complete analytical workflow to a research question, integrating results and presenting a biologically meaningful interpretation. | To be developed |

---

# Getting Started

## Prerequisites

Students should have:

- Basic familiarity with R and RStudio.
- Basic knowledge of molecular biology and gene expression.
- An understanding of fundamental biological concepts such as genes, cells and tissues.

Previous experience with single-cell RNA-seq analysis is not required.

## Software and packages

The practical modules primarily use:

- R
- RStudio
- Seurat
- Bioconductor packages
- Tidyverse
- ggplot2

Additional packages will be introduced when required by individual analytical methods.

## Recommended workflow

1. Read the module instructions before starting the practical.
2. Understand the biological and analytical purpose of each step.
3. Run the supplied R code and inspect the generated outputs.
4. Review the figures and tables rather than relying only on code execution.
5. Complete the exercises and interpret the results.
6. Keep scripts and analysis outputs organized for reproducibility.

---

# Module Materials

Each module will have its own Markdown README containing:

- Learning objectives.
- Biological and computational background.
- Dataset information and study design, where applicable.
- Step-by-step instructions.
- R code with explanations.
- Expected outputs and visualization examples.
- Interpretation and scientific considerations.
- Practical exercises or assignments.

Additional task files will be provided when students need to apply the same analytical workflow independently to another dataset or sample group.

---

# Repository Structure

The repository uses a simple structure. Module documentation is maintained as separate Markdown files at the repository root, while shared scripts, data documentation and analysis outputs are organized in dedicated directories.

```text
single-cell-course/
│
├── README.md
│
├── module01.md
├── module01_healthy_samples_task.md
├── module02.md
├── module03.md
├── module04.md
├── module05.md
├── module06.md
├── module07.md
├── module08.md
├── module09.md
├── module10.md
├── module11.md
├── module12.md
├── module13.md
└── module14.md
│
├── scripts/
│   ├── module01.R
│   ├── module02.R
│   └── ...
│
├── data/
│   └── README.md
│
└── results/
    ├── tables/
    └── figures/
```

**Note:** Files and directories will be added progressively as the corresponding modules are developed. Not every module will necessarily require a separate script or dataset.

---

# Main Practical Dataset

The main practical dataset is:

**GSE181294 — Prostate Cancer Single-Cell RNA-seq**

Hirz T. et al. (2023). *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*. Nature Communications, 14, 663.

- [GEO dataset: GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)
- [Published study](https://www.nature.com/articles/s41467-023-36325-2)

This dataset provides a research context for learning how to investigate tumour and adjacent-normal tissue, examine cellular composition and perform downstream single-cell analyses.

Additional datasets may be introduced in selected modules or exercises to demonstrate alternative experimental designs, technologies and analytical approaches.

---

# Learning Philosophy

This course emphasizes understanding the analysis rather than simply executing code.

Throughout the modules, students will learn to:

- Understand the structure and limitations of single-cell datasets.
- Evaluate experimental design and biological replicates.
- Understand the rationale behind analytical methods and their parameters.
- Interpret computational outputs in their biological context.
- Recognize technical variation and potential analytical biases.
- Distinguish exploratory observations from statistically supported conclusions.
- Develop reproducible workflows suitable for research applications.

The objective is to develop the ability to independently plan, perform, evaluate and interpret single-cell RNA-seq analyses.
