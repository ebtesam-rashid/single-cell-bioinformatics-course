# Dataset documentation

## Main dataset: GSE181294

Tan et al., *Dissecting the immune suppressive human prostate tumor microenvironment via integrated single-cell and spatial transcriptomic analyses*.

- GEO: https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181294
- Organism: Homo sapiens
- Main technology: 10x Genomics Chromium 3' scRNA-seq
- Main demonstration cohort: four matched tumour–adjacent-normal pairs (PCA17, PCA19, PCA20, PCA22)
- Student screening exercise: HP0–HP4, labelled healthy controls

### Data interpretation cautions

- GEO supplementary count matrices are processed count data, not raw FASTQ files.
- The annotation file contains published cell-type labels; students must not treat these as independently validated annotations.
- Initial screening percentages represent proportions among recovered and annotated cells, not absolute tissue cell abundance.
- The HP-labelled samples have clinical/treatment-history caveats and should be assessed rather than automatically treated as a homogeneous healthy reference.
- Confirm sample identifiers, donor identities, matrix/annotation barcode overlap and available metadata before inferential analyses.
