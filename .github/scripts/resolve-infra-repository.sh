#!/usr/bin/env bash
set -euo pipefail

: "${GH_TOKEN:?Configure INFRA_REPO_PAT for the infrastructure repository.}"
identity=$(gh api repositories/1033483814 --jq '[.id, .full_name, .owner.id, .default_branch] | @tsv')
case "$identity" in
    $'1033483814\tcleopold73/shootflow-infra\t4400092\tmain')
        echo 'cleopold73/shootflow-infra'
        ;;
    $'1033483814\tcleopold73-labs/shootflow-infra\t374459478\tmain')
        echo 'cleopold73-labs/shootflow-infra'
        ;;
    *)
        echo 'The infrastructure repository identity or default branch is unexpected.' >&2
        exit 1
        ;;
esac
