#!/bin/bash

# Arguments:
#   ${1}: Username
#   ${2}: Repository

# Clone the repo from GitLab using the `--mirror` option.
git clone "git@gitlab.com:${1}/${2}.git"

# Push to GitHub using the `--mirror` option. The `--no-verify` option skips any hooks. 
git -C "${2}" push --no-verify --mirror "git@github.com:${1}/${2}.git"

# Set push URL to the mirror location.
# git -C "${2}" remote set-url --push origin "git@github.com:${1}/${2}.git"
git -C "${2}" remote add github "git@github.com:${1}/${2}.git"

# To periodically update the repo on GitHub with what you have in GitLab.
git -C "${2}" fetch -p origin
git -C "${2}" push github --no-verify --mirror

