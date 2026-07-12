library(admixtools)
setwd("/Users/ell_thales/qpadm_project2")
RIGHT <- c("Mbuti","Italy_Sicily_Epigravettian","Russia_Kostenki_UP",
           "Serbia_IronGates_Mesolithic","Papuan","Morocco_Iberomaurusian")
CRETE <- "Greece_Crete_HgCharalambos_EMBA"

# full Anatolian pool (n=18) as comparator — the power test
f2dir <- "f2_anchor_full"
unlink(f2dir, recursive=TRUE); dir.create(f2dir)
extract_f2("merged_wide16_ba_canon", f2dir,
           pops=c("MyDNA", CRETE, "Turkey_EBA_QC", RIGHT),
           maxmiss=0, blgsize=0.05, overwrite=TRUE)
f2 <- f2_from_precomp(f2dir)

cat("\n===== qpWave: Crete_HgC vs FULL Turkey_EBA_QC (n=18) =====\n")
print(qpwave(f2, left=c(CRETE,"Turkey_EBA_QC"), right=RIGHT)$rankdrop)

cat("\n===== f4(Mbuti, MyDNA; Crete_HgC, Turkey_EBA_QC) =====\n")
cat("   negative Z -> MyDNA closer to Crete\n")
print(f4(f2, "Mbuti", "MyDNA", CRETE, "Turkey_EBA_QC"))

cat("\n===== control: f4 with Yamnaya as pop2 (should be strongly +) =====\n")
print(f4(f2, "Mbuti", "Turkey_EBA_QC", CRETE, "MyDNA"))
