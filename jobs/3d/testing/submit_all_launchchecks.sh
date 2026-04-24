#!/usr/bin/env bash
set -euo pipefail
cd /projects/${USER}/projects/ant
sbatch jobs/3d/testing/submit_10k_launchcheck.sh
sbatch jobs/3d/testing/submit_20k_launchcheck.sh
sbatch jobs/3d/testing/submit_50k_launchcheck.sh
