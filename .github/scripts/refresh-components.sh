#!/usr/bin/env bash
# Advance a workspace pin only when its configured branch contains it.
set -euo pipefail

while read -r key path; do
    section=${key%.path}
    branch=$(git config -f .gitmodules --get "$section.branch")
    url=$(git config -f .gitmodules --get "$section.url")
    [[ $url =~ ^https://github\.com/(MCC45TR/[A-Za-z0-9._-]+)\.git$ ]]
    repo=${BASH_REMATCH[1]}
    git check-ref-format --branch "$branch" >/dev/null
    pinned=$(git rev-parse "HEAD:$path")
    [[ $(git -C "$path" rev-parse HEAD) == "$pinned" ]]
    remote=$(git -C "$path" ls-remote --exit-code --heads origin "refs/heads/$branch")
    next=${remote%%$'\t'*}
    [[ $next =~ ^[0-9a-f]{40}$ ]]
    [[ $pinned != "$next" ]] || continue

    # The Actions checkout can be shallow. Compare the exact two commits
    # on GitHub before fetching any new objects into the runner.
    status=$(gh api "repos/$repo/compare/$pinned...$next?per_page=1" --jq .status)
    case $status in
        ahead)
            git -C "$path" fetch --no-tags --depth=1 origin "$next"
            git -C "$path" checkout --detach "$next"
            ;;
        behind|diverged)
            printf 'Keeping %s at %s. %s is %s.\n' "$path" "$pinned" "$branch" "$status"
            ;;
        *) exit 1 ;;
    esac
done < <(git config -f .gitmodules --get-regexp '^submodule\..*\.path$')
