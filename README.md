# Comprehensive Single-Cell RNA-seq Bioinformatics Course

A practical, research-oriented course in single-cell RNA sequencing using **R**. The course combines computational workflows with the biological and statistical reasoning needed to interpret single-cell data.

## Course Structure

<table>
  <tr>
    <td align="center" style="border: 2px solid #2563EB; border-radius: 8px; padding: 14px;">
      <strong style="color:#2563EB;">LEVEL 1 — BASIC</strong><br/>
      Modules 01–06<br/>
      Dataset discovery, preprocessing, dimensionality reduction, clustering and cell annotation
    </td>
  </tr>
  <tr>
    <td align="center" style="border: 2px solid #7C3AED; border-radius: 8px; padding: 14px;">
      <strong style="color:#7C3AED;">LEVEL 2 — ADVANCED</strong><br/>
      Modules 07–13<br/>
      Differential analysis, biological interpretation and advanced single-cell applications
    </td>
  </tr>
  <tr>
    <td align="center" style="border: 2px solid #16A34A; border-radius: 8px; padding: 14px;">
      <strong style="color:#16A34A;">FINAL RESEARCH PROJECT</strong><br/>
      Module 14<br/>
      Apply the course workflow to an independent biological question
    </td>
  </tr>
</table>

## Course Outline

### Level 1 — Basic

| Module | Topic | Materials |
|---|---|---|
| 01 | Dataset discovery, screening and loading | [Module 01](module01.md) · [Healthy samples task](module01_healthy_samples_task.md) |
| 02 | Quality control | To be developed |
| 03 | Normalization and feature selection | To be developed |
| 04 | Data integration and batch correction | To be developed |
| 05 | Dimensionality reduction and clustering | To be developed |
| 06 | Cell annotation and interpretation | To be developed |

### Level 2 — Advanced

| Module | Topic | Materials |
|---|---|---|
| 07 | Differential expression | To be developed |
| 08 | Pseudobulk analysis | To be developed |
| 09 | Differential abundance | To be developed |
| 10 | Trajectory and pseudotime analysis | To be developed |
| 11 | Cell–cell communication | To be developed |
| 12 | Tumour-specific and genomic applications | To be developed |
| 13 | Functional and pathway analysis | To be developed |
| 14 | Final Research Project | To be developed |

## Getting Started

### Requirements

- R (recent stable release)
- RStudio or another R development environment
- An internet connection for downloading public datasets
- Basic familiarity with R objects, functions and data frames

Packages are introduced and installed as they are needed in each module. The course uses R; Python lessons and Python environments are not part of this repository.

### How to use the course

1. Read the relevant module document before running its script.
2. Follow the code in sequence and inspect the output after each major step.
3. Keep the original downloaded data unchanged.
4. Save derived tables and figures in the `results/` directory.
5. Complete the exercises and record decisions that affect interpretation.

## Main Practical Dataset

The first practical module uses the public prostate cancer single-cell RNA-seq dataset **GSE181294**.

- [GEO series GSE181294](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294)
- [Associated publication](https://www.nature.com/articles/s41467-023-36325-2)

The main teaching analysis focuses on four patient-matched tumour and adjacent-normal pairs (eight samples). The separate healthy-sample task uses the HP-labelled samples and asks students to inspect their metadata and apply a comparable descriptive workflow. These HP-labelled samples should not automatically be interpreted as healthy controls without checking the original study metadata.

## Repository Contents

| Directory / File | Description |
|---|---|
| [`data/`](data/) | Downloaded datasets, processed data and dataset documentation. |
| [`scripts/`](scripts/) | R scripts used for practical demonstrations and analyses. |
| [`results/`](results/) | Tables and figures generated during the course. |
| [`module01.md`](module01.md) | Module 01 — Dataset discovery, screening and loading. |
| [`module01_healthy_samples_task.md`](module01_healthy_samples_task.md) | Student task — applying the workflow to the HP-labelled samples. |
| [`README.md`](README.md) | Course overview, structure and getting-started instructions. |

## Learning Approach

The course is designed to explain not only **how** to run an analysis, but also:

- why each analytical step is performed;
- what the underlying methods do;
- which parameters influence the results;
- how to inspect and interpret outputs;
- what assumptions and limitations should be considered; and
- how to make the workflow reproducible.

Modules will be added as their teaching materials and practical analyses are finalized.
