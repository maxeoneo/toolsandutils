#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "usage: ./update_tag_to_current_head.sh <tag name>"
else
    echo "tag name: $1";

    # delete local tag
    git tag -d $1

    # delete remote tag
    git push --delete origin $1

    # create new tag on current head
    git tag $1 HEAD

    # push new tag
    git push origin $1
fi
