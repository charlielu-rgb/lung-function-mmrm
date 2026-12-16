# Create reporting folder
out <- "results/06_tlf"
dir.create(out, recursive = TRUE, showWarnings = FALSE)

# Table 1: Participant accounting
t1 <- as.data.frame(table(Treatment = adsl$TRT01P))

# Table 2: Sex distribution
t2 <- as.data.frame(
  table(Treatment = adsl$TRT01P, Sex = adsl$SEX)
)

# Table 3: Race distribution
t3 <- as.data.frame(
  table(Treatment = adsl$TRT01P, Race = adsl$RACE)
)

# Table 4: Baseline lung function
baseline <- adre[!duplicated(adre$USUBJID), ]

t4 <- aggregate(BASE ~ TRT01P, data = baseline, FUN = mean)

t4$SD <- aggregate(
  BASE ~ TRT01P, data = baseline, FUN = sd
)$BASE

# Table 5: Observed and missing records
t5 <- as.data.frame(
  table(
    Treatment = adre$TRT01P,
    Visit = adre$AVISIT,
    Observed = adre$ANL01FL
  )
)

# Table 6: Observed change from baseline
t6 <- aggregate(
  CHG ~ TRT01P + AVISIT,
  data = a,
  FUN = mean
)

# Tables 7-11: Statistical results
t7 <- lsmeans
t8 <- effects
t9 <- ancova_effect
t10 <- covariance
t11 <- sensitivity

# Participant listing
listing <- adre

# Export tables and listing
tables <- list(
  "01_participants" = t1,
  "02_sex" = t2,
  "03_race" = t3,
  "04_baseline" = t4,
  "05_missing_data" = t5,
  "06_observed_change" = t6,
  "07_adjusted_means" = t7,
  "08_treatment_effects" = t8,
  "09_ancova" = t9,
  "10_covariance" = t10,
  "11_sensitivity" = t11,
  "14_participant_listing" = listing
)

for (name in names(tables)) {
  write.csv(
    tables[[name]],
    file.path(out, paste0(name, ".csv")),
    row.names = FALSE
  )
}

# Figure 1: Adjusted mean change by visit
png(file.path(out, "12_mmrm_means.png"),
    width = 900, height = 650)

pbo <- subset(lsmeans, TRT01P == "PBO")
trt <- subset(lsmeans, TRT01P == "TRT")

plot(
  1:4, pbo$emmean,
  type = "b", col = "blue", pch = 19,
  ylim = range(lsmeans$lower.CL, lsmeans$upper.CL),
  xaxt = "n",
  xlab = "Visit",
  ylab = "Adjusted mean change from baseline",
  main = "Lung function over time"
)

axis(1, at = 1:4, labels = 1:4)

lines(1:4, trt$emmean,
      type = "b", col = "red", pch = 19)

arrows(1:4, pbo$lower.CL, 1:4, pbo$upper.CL,
       angle = 90, code = 3, length = 0.05,
       col = "blue")

arrows(1:4, trt$lower.CL, 1:4, trt$upper.CL,
       angle = 90, code = 3, length = 0.05,
       col = "red")

legend("topleft",
       legend = c("Placebo", "Treatment"),
       col = c("blue", "red"),
       lty = 1, pch = 19)

dev.off()

# Figure 2: Treatment effects by visit
png(file.path(out, "13_treatment_effects.png"),
    width = 900, height = 650)

plot(
  1:4, effects$estimate,
  type = "b", pch = 19,
  ylim = range(0, effects$lower.CL, effects$upper.CL),
  xaxt = "n",
  xlab = "Visit",
  ylab = "Treatment minus placebo",
  main = "MMRM treatment effects"
)

axis(1, at = 1:4, labels = 1:4)

arrows(1:4, effects$lower.CL,
       1:4, effects$upper.CL,
       angle = 90, code = 3, length = 0.05)

abline(h = 0, lty = 2)

dev.off()

# List expected output files
output_files <- c(
  paste0(names(tables), ".csv"),
  "12_mmrm_means.png",
  "13_treatment_effects.png"
)

cat(length(output_files), "statistical outputs generated.\n")
