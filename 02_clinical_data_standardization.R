library(mmrm)

# Create output folders
dir.create("results/01_raw_data", recursive = TRUE, showWarnings = FALSE)
dir.create("results/02_sdtm", recursive = TRUE, showWarnings = FALSE)
writeLines("*", "results/.gitignore")

# Load source data
raw <- as.data.frame(mmrm::fev_data)

# Validate source data
stopifnot(
  nrow(raw) == 800,
  length(unique(raw$USUBJID)) == 200,
  !anyDuplicated(raw[c("USUBJID", "AVISIT")])
)

# DM: Demographics and treatment
subjects <- raw[!duplicated(raw$USUBJID), ]

dm <- data.frame(
  STUDYID = "FEV01",
  DOMAIN = "DM",
  USUBJID = subjects$USUBJID,
  ARM = subjects$ARMCD,
  SEX = subjects$SEX,
  RACE = subjects$RACE
)

# RE: Respiratory measurements
re <- data.frame(
  STUDYID = "FEV01",
  DOMAIN = "RE",
  USUBJID = raw$USUBJID,
  VISIT = raw$AVISIT,
  RETESTCD = "FEV1",
  RETEST = "Forced expiratory volume",
  REORRES = raw$FEV1,
  BASE = raw$FEV1_BL
)

# Export datasets
write.csv(raw, "results/01_raw_data/fev_data.csv", row.names = FALSE)
write.csv(dm, "results/02_sdtm/DM.csv", row.names = FALSE)
write.csv(re, "results/02_sdtm/RE.csv", row.names = FALSE)

print(table(dm$ARM))
cat("SDTM completed.\n")
