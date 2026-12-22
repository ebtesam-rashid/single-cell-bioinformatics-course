# ============================================================
# Download GSE181294 supplementary files
# Run from the repository root.
# ============================================================

raw_dir <- file.path("data", "raw")
dir.create(raw_dir, recursive = TRUE, showWarnings = FALSE)

base_url <- paste0(
  "https://ftp.ncbi.nlm.nih.gov/geo/series/",
  "GSE181nnn/GSE181294/suppl/"
)

files_to_download <- c(
  "GSE181294_RAW.tar",
  "GSE181294_scRNAseq.ano.csv.gz"
)

for (file_name in files_to_download) {
  destination <- file.path(raw_dir, file_name)

  if (!file.exists(destination)) {
    message("Downloading: ", file_name)
    download.file(
      url = paste0(base_url, file_name),
      destfile = destination,
      mode = "wb",
      method = "libcurl"
    )
  } else {
    message("Already exists; skipping: ", file_name)
  }
}

# Inspect archive contents without extracting the full archive.
archive_file <- file.path(raw_dir, "GSE181294_RAW.tar")

if (file.exists(archive_file)) {
  archive_contents <- untar(archive_file, list = TRUE)
  writeLines(
    archive_contents,
    con = file.path(raw_dir, "GSE181294_RAW_contents.txt")
  )
  message("Archive inventory saved to data/raw/GSE181294_RAW_contents.txt")
}

message("Download step completed.")
