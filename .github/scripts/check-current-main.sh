#!/usr/bin/env bash
set -euo pipefail

identity=$(gh api "repositories/${GITHUB_REPOSITORY_ID}" \
    --jq '[.full_name, .owner.id, .default_branch] | @tsv')
expected_identity=$(printf '%s\t%s\tmain' "${GITHUB_REPOSITORY}" "${GITHUB_REPOSITORY_OWNER_ID}")
if [[ "$identity" != "$expected_identity" ]]; then
    echo 'The repository identity or default branch changed after this run started.' >&2
    exit 1
fi

current_main=$(gh api "repos/${GITHUB_REPOSITORY}/git/ref/heads/main" --jq '.object.sha')
if [[ "$GITHUB_REF" != refs/heads/main || "$current_main" != "$GITHUB_SHA" ]]; then
    echo 'Publishing requires the current main commit.' >&2
    exit 1
fi
