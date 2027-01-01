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

Read the paper's *Data availability* and *Code availability* sections to understand where the authors deposited the data and analysis resources. We will use the authors' publicly available datasets for this practical.

## 2. Project organization

Before downloading the data, create the following folder structure for your project:

```text
Module01_Dataset_Discovery/
│
├── data/
│   ├── raw/
│   └── normalized/
│
├── scripts/
│
├── results/
│   ├── figures/
│   └── tables/
│
└── README.md
```

Each directory has a specific purpose:

- **data/raw/** — Raw count matrices and cell annotation files downloaded from the study.
- **data/normalized/** — Normalized expression matrices provided by the authors.
- **scripts/** — R scripts developed during the practical.
- **results/figures/** — Figures generated during the analysis.
- **results/tables/** — Summary tables and other tabular outputs.

Keep the original downloaded files unchanged. Any additional processed data generated during the practical should be saved separately rather than overwriting the original files.

## 3. Download and organize the data

### 3.1 Locate the data

Open the research paper and review its *Data availability* and *Code availability* sections. Follow the information provided by the authors to access their data and analysis resources.

The authors provide three datasets required for this practical through the following Google Drive links:

1. **Raw scRNA-seq count matrices:** [Download](https://drive.google.com/file/d/1Fripgmxtww-QgcwmCQOKpf2lOwrPgKyS/view?usp=sharing)
2. **Normalized scRNA-seq count matrices:** [Download](https://drive.google.com/file/d/1ZN0PehyEPQDqx2fF0XuqQLwFazBXy2nG/view?usp=sharing)
3. **Cell annotations:** [Download](https://drive.google.com/file/d/1kJw4UavRdWU0d_fEpuY0TovXwPVZx4t4/view?usp=sharing)

### 3.2 Save the downloaded files

After downloading, organize the files as follows:

- Save the raw count matrices and cell annotations in `data/raw/`.
- Save the normalized count matrices in `data/normalized/`.

**Important:** We will keep the raw and normalized expression matrices separate because they serve different purposes in the analysis. The raw matrices will be used when working with raw gene expression counts, while the normalized matrices will be used where appropriate for downstream analysis.

You do not need to download the complete `GSE181294_RAW.tar` archive from GEO for this practical.
