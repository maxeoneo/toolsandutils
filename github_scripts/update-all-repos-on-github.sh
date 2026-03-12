#!/bin/bash

user=maxeoneo
pathToScript=~/git/maxeoneo/toolsandutils/github_scripts/gitlab-to-github.sh


for f in *; do
    if [ -d "$f" ]; then
        # $f is a directory
        $pathToScript $user $f
    fi
done