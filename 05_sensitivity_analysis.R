# Final visit ANCOVA
final <- subset(a, AVISIT == last_visit)

ancova <- lm(CHG ~ TRT01P + BASE, data = final)

ancova_means <- emmeans(ancova, ~ TRT01P)

ancova_effect <- as.data.frame(
  summary(
    contrast(ancova_means, "revpairwise"),
    infer = c(TRUE, TRUE)
  )
)

# Alternative covariance structures
fit_ar1h <- mmrm(
  CHG ~ TRT01P * AVISIT + BASE * AVISIT +
    ar1h(AVISIT | USUBJID),
  data = a,
  reml = TRUE
)

fit_cs <- mmrm(
  CHG ~ TRT01P * AVISIT + BASE * AVISIT +
    cs(AVISIT | USUBJID),
  data = a,
  reml = TRUE
)

fit_ar1 <- mmrm(
  CHG ~ TRT01P * AVISIT + BASE * AVISIT +
    ar1(AVISIT | USUBJID),
  data = a,
  reml = TRUE
)

# Compare model fit
covariance <- data.frame(
  Structure = c("UN", "AR1H", "CS", "AR1"),
  AIC = c(
    AIC(fit),
    AIC(fit_ar1h),
    AIC(fit_cs),
    AIC(fit_ar1)
  )
)

covariance <- covariance[order(covariance$AIC), ]

# Treatment-by-visit interaction
interaction_tests <- as.data.frame(joint_tests(fit))

# Missing treatment observations at final visit
final_all <- subset(adre, AVISIT == last_visit)

missing_fraction <- mean(
  is.na(final_all$CHG[final_all$TRT01P == "TRT"])
)

# Illustrative fixed-SE delta sensitivity
delta <- seq(0, 10, by = 0.5)

sensitivity <- data.frame(
  Delta = delta,
  Estimate = primary$estimate - delta * missing_fraction,
  Lower = primary$lower.CL - delta * missing_fraction,
  Upper = primary$upper.CL - delta * missing_fraction
)

# Delta at which lower confidence limit reaches zero
tipping_point <- primary$lower.CL / missing_fraction

# Display results
print(ancova_effect)
print(covariance)
print(interaction_tests)
print(sensitivity)
print(tipping_point)

cat("Sensitivity analyses completed.\n")
