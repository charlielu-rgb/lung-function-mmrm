library(mmrm)
library(emmeans)

# Select observed follow-up records
a <- subset(adre, ANL01FL == "Y")

a$USUBJID <- factor(a$USUBJID)

# Primary MMRM
fit <- mmrm(
  CHG ~ TRT01P * AVISIT + BASE * AVISIT +
    us(AVISIT | USUBJID),
  data = a,
  reml = TRUE
)

# Adjusted means by treatment and visit
means <- emmeans(fit, ~ TRT01P | AVISIT)

# Treatment minus placebo
differences <- contrast(means, method = "revpairwise")

# Extract estimates and confidence intervals
lsmeans <- as.data.frame(confint(means))

effects <- as.data.frame(
  summary(differences, infer = c(TRUE, TRUE))
)

# Primary endpoint: final visit
last_visit <- tail(levels(a$AVISIT), 1)

primary <- subset(effects, AVISIT == last_visit)

# Display results
print(summary(fit))
print(lsmeans)
print(effects)
print(primary)

cat("Primary MMRM completed.\n")
