# Repository structure

```text
single-cell-bioinformatics-course/
├── README.md
├── COURSE_OUTLINE.md
├── STRUCTURE.md
├── DATASETS.md
├── .gitignore
├── modules/
│   ├── 01_dataset_discovery_screening/
│   │   ├── README.md
│   │   ├── lesson/
│   │   │   └── 01_dataset_discovery_screening.Rmd
│   │   ├── scripts/
│   │   │   └── download_GSE181294.R
│   │   ├── exercises/
│   │   │   └── student_assignment.md
│   │   └── solutions/
│   └── ...
├── data/
│   ├── raw/
│   └── processed/
├── results/
│   ├── figures/
│   └── tables/
└── references/
```

## Content conventions

- `lesson/`: student-facing lesson, explanations, code and expected outputs.
- `scripts/`: reusable standalone R scripts.
- `exercises/`: student tasks without answers.
- `solutions/`: instructor solutions; keep private until appropriate.
- `data/`: local data only; do not commit large source datasets.
- `results/`: generated tables and figures; commit only selected, small teaching outputs.

Each module should have a short `README.md` describing prerequisites, learning objectives, files and expected outputs.
