#!/bin/bash
set -euo pipefail
cd /Users/ell_thales/qpadm_project2

# Canonical BA analysis panel = raw merge, minus the first-degree Yamnaya duplicate.
# I0443.AG / I25026.AG are a father-son pair; I25026 (lower coverage) is dropped.
# This reproduces the published 67.9 / 32.1, p = 0.909.

awk 'BEGIN{OFS="\t"} { if ($1=="I25026.AG") $3="Ignore"; print $1,$2,$3 }' \
    merged_wide16_ba_final.ind > merged_wide16_ba_canon.ind
ln -sf merged_wide16_ba_final.geno merged_wide16_ba_canon.geno
ln -sf merged_wide16_ba_final.snp  merged_wide16_ba_canon.snp

echo "Yamnaya n = $(awk '$3=="Russia_Samara_EBA_Yamnaya_QC"' merged_wide16_ba_canon.ind | wc -l | tr -d ' ')   (expect 29)"
echo "I25026 status: $(awk '$1=="I25026.AG" {print $3}' merged_wide16_ba_canon.ind)"
