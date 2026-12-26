#!/usr/bin/env bash

rm i; mkfifo i
# cat sample.txt |
aocurl -s https://adventofcode.com/2022/day/6/input |
	{ tee \
		>(
			grep -oP '(.)(?!\1)(.)(?!\1|\2)(.)(?!\1|\2|\3).' |
			head -1 >i
		)
	} | 
	sed -E "s|`<i`.*|...|" |
	wc -c
