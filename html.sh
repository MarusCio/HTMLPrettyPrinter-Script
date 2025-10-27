#!/bin/bash

NumeFisier=$1
taburi=0


if [ ! -e "$NumeFisier" ]; then
    echo "$NumeFisier nu exista"
    exit 1
fi

taguri=$(grep -oP '<[^>]+>' "$NumeFisier")

while read -r tag
do
	if echo "$tag" | grep -qE '^</'
	then
        taburi=$((taburi - 1))
    	fi

	printf "%s%s\n" "$(printf '\t%.0s' $(seq 1 $taburi))" "$tag"

	if echo "$tag" | grep -qE '^<[^/!?][^>]*[^/]$'; then
        taburi=$((taburi + 1))
 	fi
done <<< "$taguri"

