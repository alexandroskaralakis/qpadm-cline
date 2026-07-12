library(admixtools)
setwd("/Users/ell_thales/qpadm_project2")

RIGHT <- c("Mbuti","Italy_Sicily_Epigravettian","Russia_Kostenki_UP",
           "Serbia_IronGates_Mesolithic","Papuan","Morocco_Iberomaurusian")
YAM   <- "Russia_Samara_EBA_Yamnaya_QC"

f2dir <- "f2_ba_cline"
unlink(f2dir, recursive=TRUE); dir.create(f2dir)
extract_f2("wide16_ebasplit", f2dir,
           pops = c("MyDNA","Turkey_EBA_AEG","Turkey_EBA_INLAND","Turkey_EBA_EAST",
                    YAM, RIGHT),
           maxmiss = 0, blgsize = 0.05, overwrite = TRUE)
f2 <- f2_from_precomp(f2dir)

for (src in c("Turkey_EBA_AEG","Turkey_EBA_INLAND","Turkey_EBA_EAST")) {
  cat("\n=====", src, "+ Yamnaya  ->  MyDNA =====\n")
  r <- qpadm(f2, left=c(src, YAM), right=RIGHT, target="MyDNA")
  print(r$weights); print(r$rankdrop[1,])
}
cat("\n   POOLED REFERENCE (f2_ba_mm0, different basis): 67.9 / 32.1, p = 0.909\n")
