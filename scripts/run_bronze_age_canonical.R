# CANONICAL BRONZE AGE MODEL — corrected 2026-07-12
# Published: Turkey_EBA_QC 67.9% / Russia_Samara_EBA_Yamnaya_QC 32.1%, p = 0.909
# NOTE: uses merged_wide16_ba_canon (Yamnaya kin-pruned, n=29). The raw merge
# merged_wide16_ba_final carries n=30 and returns 68.0/32.0, p=0.905 — NOT the published value.
library(admixtools)
setwd("/Users/ell_thales/qpadm_project2")

PREFIX <- "merged_wide16_ba_canon"
TARGET <- "MyDNA"
LEFT   <- c("Turkey_EBA_QC", "Russia_Samara_EBA_Yamnaya_QC")
RIGHT  <- c("Mbuti", "Italy_Sicily_Epigravettian", "Russia_Kostenki_UP",
            "Serbia_IronGates_Mesolithic", "Papuan", "Morocco_Iberomaurusian")

f2dir <- "f2_ba_canonical"
unlink(f2dir, recursive = TRUE); dir.create(f2dir)
extract_f2(PREFIX, f2dir, pops = c(TARGET, LEFT, RIGHT),
           maxmiss = 0, blgsize = 0.05, overwrite = TRUE)
res <- qpadm(f2_from_precomp(f2dir), left = LEFT, right = RIGHT, target = TARGET)
print(res$weights); print(res$rankdrop[1, ])
cat("\n   MUST MATCH: 0.679 / 0.321, p = 0.909\n")
