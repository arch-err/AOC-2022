#!/usr/bin/env bash

LIMIT=30000000
CAPACITY=70000000
# rm -rf ./tmp
# mkdir ./tmp
# aocurl -s https://adventofcode.com/2022/day/7/input |
# 	while read line; do
# 		echo "$line" |
# 			sed -E '
# 				s|^dir|mkdir|
# 				s|^\$ (cd )/|\1./tmp|
# 				s|^\$ (cd )|\1|
# 				/^\$ ls$/d
# 				s|^([0-9]+) (.+)|echo \1 > \2|
# 			'
# 	done | bash


find ./tmp -type d -print0 |
    while IFS= read -r -d '' dir; do
		printf "$dir:"
        find "$dir" -type f -exec cat {} + |
			paste -sd+ |
			bc
    done |
	sort -t: -k2,2nr |
	cut -d: -f2 |
	{
		read total
		awk -v needed="$((total-$CAPACITY+$LIMIT))" '$0 >= needed'
	} |
		tail -1
