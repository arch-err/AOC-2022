#!/usr/bin/env bash

# aocurl -s https://adventofcode.com/2022/day/8/input |
transpose() {
	# tee >(rg . >/dev/stderr) |
	sed -E "
		s/./& /g
		s/ $//
	" |
	datamash -W transpose |
	sed -E "s/\t//g"
}

# printf "12\n34\n" |
cat sample.txt |
	tee >(
		transpose |
		tee >(
			transpose |
			tee >(
				transpose 
			) |
			rev
		) |
		cat
	) | 
	cat |
	tee >(rg . > /dev/stderr) |
	while read line; do
		fold -w1 <<<$line |
		while read l; do
			echo $l
			echo $l
		done |
		tail +2 |
		head -n-1 |
		paste -sd'<\n' |
		nl
		# bc |
		# paste -sd'\0' |
		# sed -E '
		# 	s|(1*)0*|1\1|
		# 	s|.|&+|g
		# 	s|\+$||
		# '
	continue
	done 
	# paste -sd+ |
	# bc

