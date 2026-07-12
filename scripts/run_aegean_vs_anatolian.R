library(admixtools)
setwd("/Users/ell_thales/qpadm_project2")
RIGHT <- c("Mbuti","Italy_Sicily_Epigravettian","Russia_Kostenki_UP",
           "Serbia_IronGates_Mesolithic","Papuan","Morocco_Iberomaurusian")
MIN  <- "Greece_Minoan_POOL"; MYC <- "Greece_Mycenaean_POOL"
WEST <- "Turkey_EBA_WEST";    TN  <- "Turkey_N_QC"
IRAN <- "Iran_GanjDareh_N_QC"; ENEO <- "Russia_Eneolithic_Steppe_QC"

f2dir <- "f2_aegean_test"
unlink(f2dir, recursive=TRUE); dir.create(f2dir)
extract_f2("postBA_west", f2dir,
           pops=c("MyDNA", MIN, MYC, WEST, TN, IRAN, ENEO, RIGHT),
           maxmiss=0, blgsize=0.05, overwrite=TRUE)
f2 <- f2_from_precomp(f2dir)

show <- function(lab, p2, p3, p4) {
  r <- f4(f2, "Mbuti", p2, p3, p4)
  cat(sprintf("  %-46s est %+.6f  SE %.6f  Z %+6.2f  p %.4g\n",
              lab, r$est, r$se, r$z, r$p))
}

cat("\n######## SIGN CONVENTION (re-verified on THIS basis) ########\n")
cat("negative Z  =>  pop2 is closer to pop3\n")
show("CONTROL Minoan : TurkeyN vs steppe  [expect --]", MIN, TN, ENEO)

cat("\n######## A. Does each Aegean anchor beat Anatolia? ########\n")
cat("f4(Mbuti, MyDNA; <Aegean>, Turkey_EBA_WEST)   negative => MyDNA closer to the Aegean anchor\n")
show("MyDNA : MINOAN    vs Turkey_EBA_WEST", "MyDNA", MIN, WEST)
show("MyDNA : MYCENAEAN vs Turkey_EBA_WEST", "MyDNA", MYC, WEST)

cat("\n######## B. The old comparator, both anchors ########\n")
show("MyDNA : MINOAN    vs Turkey_N (ancestor)", "MyDNA", MIN, TN)
show("MyDNA : MYCENAEAN vs Turkey_N (ancestor)", "MyDNA", MYC, TN)

cat("\n######## C. Head-to-head: can we tell the Aegean anchors apart? ########\n")
show("MyDNA : MINOAN    vs MYCENAEAN", "MyDNA", MIN, MYC)

cat("\n######## D. Sanity: is Mycenaean itself closer to Minoan than to Anatolia? ########\n")
cat("(Mycenaean is 86.9% Minoan by this project's audit — must be strongly negative)\n")
show("MYCENAEAN : MINOAN vs Turkey_EBA_WEST", MYC, MIN, WEST)

cat("\n######## E. qpWave separability, this basis ########\n")
for (pr in list(c(MIN,WEST), c(MYC,WEST), c(MIN,MYC))) {
  rd <- qpwave(f2, left=pr, right=RIGHT)$rankdrop
  cat(sprintf("  %-24s vs %-20s  chisq %6.2f  p %.4g\n",
              pr[1], pr[2], rd$chisq[1], rd$p[1]))
}
