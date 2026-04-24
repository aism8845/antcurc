#!/usr/bin/env bash
set -u
cd /projects/${USER}/projects/ant || exit 2
mkdir -p outputs/3d/.submit_40k_r1
log=outputs/3d/submit_40k_r1_retry.log
cases=(
  "lc001 jobs/3d/submit_40k_caseK24G15K30_lc001_a002_r1.sh"
  "lc0015 jobs/3d/submit_40k_caseK24G15K30_lc0015_a002_r1.sh"
  "lc003 jobs/3d/submit_40k_caseK24G15K30_lc003_a002_r1.sh"
  "lc0075 jobs/3d/submit_40k_caseK24G15K30_lc0075_a002_r1.sh"
)
for row in "${cases[@]}"; do
  read -r tag script <<< "$row"
  marker="outputs/3d/.submit_40k_r1/${tag}.submitted"
  if [[ -s "$marker" ]]; then
    echo "$(date -Is) SKIP $tag already marked $(cat "$marker")" | tee -a "$log"
    continue
  fi
  while true; do
    echo "$(date -Is) SUBMIT $tag $script" | tee -a "$log"
    out=$(sbatch "$script" 2>&1)
    rc=$?
    echo "$(date -Is) rc=$rc $out" | tee -a "$log"
    if [[ $rc -eq 0 && "$out" == Submitted\ batch\ job* ]]; then
      printf '%s\n' "$out" > "$marker"
      break
    fi
    sleep 120
  done
done
