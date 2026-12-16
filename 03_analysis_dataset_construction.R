# Create output folder
dir.create("results/03_adam", recursive = TRUE, showWarnings = FALSE)

# ADSL: Subject-level analysis dataset
adsl <- dm[c("STUDYID", "USUBJID", "SEX", "RACE")]

adsl$TRT01P <- factor(dm$ARM, levels = c("PBO", "TRT"))
adsl$FASFL <- "Y"

# ADRE: Respiratory analysis dataset
adre <- re[c("STUDYID", "USUBJID")]

i <- match(adre$USUBJID, adsl$USUBJID)

adre$TRT01P <- adsl$TRT01P[i]
adre$AVISIT <- factor(re$VISIT)
adre$AVISITN <- as.integer(adre$AVISIT)
adre$PARAMCD <- "FEV1"
adre$PARAM <- "Forced expiratory volume"
adre$BASE <- re$BASE
adre$AVAL <- re$REORRES

# Change from baseline
adre$CHG <- adre$AVAL - adre$BASE

# Analysis flag
adre$ANL01FL <- ifelse(is.na(adre$CHG), "N", "Y")

# Validate datasets
stopifnot(
  nrow(adsl) == 200,
  nrow(adre) == 800,
  !anyDuplicated(adsl$USUBJID),
  !anyNA(adre$TRT01P),
  sum(adre$ANL01FL == "Y") == 537
)

# Export datasets
write.csv(adsl, "results/03_adam/ADSL.csv", row.names = FALSE)
write.csv(adre, "results/03_adam/ADRE.csv", row.names = FALSE)

print(table(adre$AVISIT, adre$ANL01FL))
cat("ADaM completed.\n")
