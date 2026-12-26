#!/usr/bin/env bash

# aocurl -s https://adventofcode.com/2022/day/6/input |
cat sample.txt |
	grep -boP '(.)(?!\1)(.)(?!\1|\2)(.)(?!\1|\2|\3).' |
	head -1 |
	sed -E 's|(.+):.*|\1+4|' |
	bc
