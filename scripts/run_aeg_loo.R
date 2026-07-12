library(admixtools)
setwd("/Users/ell_thales/qpadm_project2")
RIGHT <- c("Mbuti","Italy_Sicily_Epigravettian","Russia_Kostenki_UP",
           "Serbia_IronGates_Mesolithic","Papuan","Morocco_Iberomaurusian")

run <- function(prefix, pop, f2tag) {
  f2dir <- paste0("f2_", f2tag)
  unlink(f2dir, recursive=TRUE); dir.create(f2dir)
  extract_f2(prefix, f2dir,
             pops=c(pop,"Turkey_N_QC","Iran_GanjDareh_N_QC",RIGHT),
             maxmiss=0, blgsize=0.05, overwrite=TRUE)
  r <- qpadm(f2_from_precomp(f2dir),
             left=c("Turkey_N_QC","Iran_GanjDareh_N_QC"), right=RIGHT, target=pop)
  print(r$weights); print(r$rankdrop[1,])
}

cat("\n######## LEAVE-ONE-OUT (n=2 each) ########\n")
for (T in c("I5733","I5735","ulu117")) {
  cat("\n===== dropped:", T, "=====\n")
  run(paste0("decomp_panel/loo_",T), "AEG_LOO", paste0("aegloo_",T))
}

cat("\n######## SINGLES (n=1 each) ########\n")
for (T in c("I5733","I5735","ulu117")) {
  cat("\n===== solo:", T, "=====\n")
  run(paste0("decomp_panel/solo_",T), "AEG_SOLO", paste0("aegsolo_",T))
}
cat("\n   FULL TRIO REFERENCE: Turkey_N 77.8 / Iran 22.2, p = 0.846\n")
