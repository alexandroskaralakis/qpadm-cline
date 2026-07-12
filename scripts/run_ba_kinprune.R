library(admixtools)
setwd("/Users/ell_thales/qpadm_project2")
RIGHT <- c("Mbuti","Italy_Sicily_Epigravettian","Russia_Kostenki_UP",
           "Serbia_IronGates_Mesolithic","Papuan","Morocco_Iberomaurusian")
LEFT  <- c("Turkey_EBA_QC","Russia_Samara_EBA_Yamnaya_QC")

go <- function(prefix, tag) {
  f2dir <- paste0("f2_kin_", tag)
  unlink(f2dir, recursive = TRUE); dir.create(f2dir)
  extract_f2(prefix, f2dir, pops = c("MyDNA", LEFT, RIGHT),
             maxmiss = 0, blgsize = 0.05, overwrite = TRUE)
  r <- qpadm(f2_from_precomp(f2dir), left = LEFT, right = RIGHT, target = "MyDNA")
  cat("\n=====", tag, "=====\n"); print(r$weights); print(r$rankdrop[1, ])
}

go("merged_wide16_ba_final", "n30_ASIS")
go("wide16_yamprune25026",   "n29_drop_I25026")
go("wide16_yamprune0443",    "n29_drop_I0443")
cat("\n   REPAIR PROOF: n30_ASIS must return 67.9 / 32.1, p = 0.909\n")
cat("   PUBLISHED CARD claims n=29 — which the panel never was.\n")
