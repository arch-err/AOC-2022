#!/usr/bin/env bash

split() {
	while read -r s; do
		fold -w$((${#s}/2)) <<< $s
	done
}
chardiff() {
	while read -r a b; do
		diff --changed-g= \
			<(fold -w1 <<< $a) \
			<(fold -w1 <<< $b) |
			sort -u
	done
}
aocurl -s https://adventofcode.com/2022/day/3/input |
	split |
	paste - - |
	chardiff |
	xargs -n1 expr index `printf '%s' {a..z} {A..Z}` |
	paste -sd+ |
	bc
