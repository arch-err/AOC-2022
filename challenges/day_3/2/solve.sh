#!/usr/bin/env bash

chardiff() {
	while read -r a b c; do
		diff --changed-g= \
			<(diff --changed-g= \
				<(fold -w1 <<< "$a" | sort -u) \
				<(fold -w1 <<< "$b" | sort -u)) \
			<(fold -w1 <<< "$c" | sort -u) |
			sort -u
	done
}

aocurl -s https://adventofcode.com/2022/day/3/input |
	paste - - - |
	chardiff |
	xargs -n1 expr index `printf '%s' {a..z} {A..Z}` |
	paste -sd+ |
	bc

