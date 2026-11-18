#!/usr/bin/env bash

mkfifo i


# cat ../1/sample.txt |
aocurl -s https://adventofcode.com/2022/day/5/input |
	tee \
	>(  
		exec>/dev/null
		grep move |
			sed -E "s/move (.+) from (.+) to (.+)/\2norm _\1dl\n\3norm P\n/" \
			>i
	) |
	sed -E '
		/^(move|$| 1)/d
		s|.(.)..?|\1\t|g
	' |
	datamash transpose |
	sed ' 
		s/\t//g
		s/^ \+//g
		/^$/d
	' |
	vim \
		-u NONE \
		-ni NONE \
		-es /dev/stdin \
		-S i \
		'+w! /dev/stdout|q!' |
	cut -c1 |
    paste -sd'\0'
rm i
