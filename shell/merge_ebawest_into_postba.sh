#!/bin/bash
set -euo pipefail
cd /Users/ell_thales/qpadm_project2
MASTER=v66.p1_1240K.aadr.patch.PUB
CONVERTF=/Users/ell_thales/miniconda3/pkgs/admixtools-8.0.2-ha8dfbab_0/bin/convertf
MERGEIT=$(dirname $CONVERTF)/mergeit

# 1. extract the 12 WEST individuals from the 1240K master as their own EIGENSTRAT set
cat > /tmp/west12.txt <<IDS
I5733.AG
I5735.AG
ulu117.SG
I5740.AG
I5741.AG
I5742.SG
I5743.SG
I5744.AG
I7079.AG
MA2210.SG
MA2212.SG
MA2213.SG
IDS
echo "### WEST roster (expect 12): $(wc -l < /tmp/west12.txt | tr -d ' ')"

awk 'NR==FNR {w[$1]=1; next}
     { pop = ($1 in w) ? "Turkey_EBA_WEST" : "Ignore"; print $1"\t"$2"\t"pop }' \
     /tmp/west12.txt ${MASTER}.ind > ebawest.ind
echo "Turkey_EBA_WEST"  > /tmp/poplist_west.txt
awk '$3!="Ignore"' ebawest.ind | wc -l | xargs echo "  non-Ignore in relabelled master:"

cat > par.convertf.ebawest <<PAR
genotypename:    ${MASTER}.geno
snpname:         ${MASTER}.snp
indivname:       ebawest.ind
outputformat:    EIGENSTRAT
genotypeoutname: ebawest_only.geno
snpoutname:      ebawest_only.snp
indivoutname:    ebawest_only.ind
poplistname:     /tmp/poplist_west.txt
PAR
$CONVERTF -p par.convertf.ebawest 2>&1 | tail -3
echo "### ebawest_only: $(wc -l < ebawest_only.ind | tr -d ' ') inds, $(wc -l < ebawest_only.snp | tr -d ' ') SNPs"
head -c 8 ebawest_only.geno | xxd | head -1   # must NOT be TGENO

# 2. merge into the published postBA panel
cat > par.mergeit.ebawest <<PAR
geno1: merged_postBA_pr.geno
snp1:  merged_postBA_pr.snp
ind1:  merged_postBA_pr.ind
geno2: ebawest_only.geno
snp2:  ebawest_only.snp
ind2:  ebawest_only.ind
genooutfilename: postBA_west.geno
snpoutfilename:  postBA_west.snp
indoutfilename:  postBA_west.ind
outputformat: EIGENSTRAT
docheck: YES
hashcheck: YES
allowdups: NO
PAR
$MERGEIT -p par.mergeit.ebawest 2>&1 | tail -6

echo
echo "### merged panel"
echo "  SNPs: $(wc -l < postBA_west.snp | tr -d ' ')   (postBA_pr had $(wc -l < merged_postBA_pr.snp | tr -d ' '))"
for P in Greece_Minoan_POOL Turkey_N_QC Turkey_EBA_WEST MyDNA Iran_GanjDareh_N_QC Russia_Eneolithic_Steppe_QC; do
  printf "  %-30s n=%s\n" "$P" "$(awk -v p="$P" '$3==p' postBA_west.ind | wc -l | tr -d ' ')"
done
