# Create QC folder
dir.create("results/07_qc", recursive = TRUE, showWarnings = FALSE)

# Automated quality checks
checks <- c(
  "Source records" =
    nrow(raw) == 800,

  "Source participants" =
    length(unique(raw$USUBJID)) == 200,

  "DM records" =
    nrow(dm) == 200,

  "RE records" =
    nrow(re) == 800,

  "ADSL records" =
    nrow(adsl) == 200,

  "ADRE records" =
    nrow(adre) == 800,

  "Placebo participants" =
    sum(adsl$TRT01P == "PBO") == 105,

  "Treatment participants" =
    sum(adsl$TRT01P == "TRT") == 95,

  "Unique participants" =
    !anyDuplicated(adsl$USUBJID),

  "Unique participant visits" =
    !anyDuplicated(adre[c("USUBJID", "AVISIT")]),

  "Observed follow-up records" =
    nrow(a) == 537,

  "Observed participants" =
    length(unique(a$USUBJID)) == 197,

  "Change from baseline" =
    all(abs(a$CHG - (a$AVAL - a$BASE)) < 1e-10),

  "Primary treatment estimate" =
    abs(primary$estimate - 5.004) < 0.01,

  "Primary confidence interval" =
    abs(primary$lower.CL - 1.616) < 0.02 &&
    abs(primary$upper.CL - 8.392) < 0.02,

  "ANCOVA estimate" =
    abs(ancova_effect$estimate - 4.826) < 0.01,

  "Statistical outputs" =
    length(output_files) == 14 &&
    all(file.exists(file.path(out, output_files)))
)

# Save quality control results
qc <- data.frame(
  Check = names(checks),
  Result = ifelse(checks, "PASS", "FAIL")
)

write.csv(qc, "results/07_qc/checks.csv", row.names = FALSE)

capture.output(
  sessionInfo(),
  file = "results/07_qc/session.txt"
)

print(qc)

cat(sum(checks), "/", length(checks), "QC checks passed.\n")

stopifnot(all(checks))

# Generate simple statistical report
report <- file.path(out, "report.html")

writeLines(c(
  "<html><body>",
  "<h1>Longitudinal Lung Function Analysis</h1>",
  sprintf("<p>Visit 4 treatment effect: %.3f</p>", primary$estimate),
  sprintf("<p>95%% CI: %.3f to %.3f</p>",
          primary$lower.CL, primary$upper.CL),
  sprintf("<p>P-value: %.4f</p>", primary$p.value),
  sprintf("<p>ANCOVA estimate: %.3f</p>", ancova_effect$estimate),
  sprintf("<p>QC checks passed: %d/%d</p>", sum(checks), length(checks))
), report)

# Include statistical tables
for (name in names(tables)) {
  cat(
    "<h2>", name, "</h2>",
    "<pre>",
    capture.output(print(tables[[name]], row.names = FALSE)),
    "</pre>",
    file = report, append = TRUE
  )
}

# Include figures
cat(
  "<h2>Adjusted mean change</h2>",
  "<img src='12_mmrm_means.png' width='700'>",
  "<h2>Treatment effects</h2>",
  "<img src='13_treatment_effects.png' width='700'>",
  "</body></html>",
  file = report, append = TRUE
)

cat("Quality control completed.\n")
