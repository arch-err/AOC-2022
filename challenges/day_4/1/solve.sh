#!/usr/bin/env bash

aocurl -s https://adventofcode.com/2022/day/4/input |
	sed -E '
		s/(.*)-(.*),\1-\2/1\n1/
		s/(.*)-(.*),(.*)-(.*)/\1<=\3\n\4<=\2\n\3<=\1\n\2<=\4/
	' |
	bc |
	paste - - |
	rg 1\\t1 -c
