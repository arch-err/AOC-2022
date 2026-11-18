#!/usr/bin/env bash

aocurl -s https://adventofcode.com/2022/day/4/input |
	sed -E '
		s/(.*)-(.*),\1-\2/1\n1/
		s/(.*)-(.*),(.*)-(.*)/\1<=\4\n\3<=\2/
	' |
	bc |
	paste - - |
	rg 1\\t1 -c
