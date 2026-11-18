#!/usr/bin/env bash

aocurl -s https://adventofcode.com/2022/day/2/input |
    tr 'ABCXYZ' '123123' |
    sed -E '
	s|(.) \1|\1+3| 
	s|3 1|7|
	s|1 3|3| 
	s|[32] ([21])|\1|
	s|[12] ([23])|\1+6|
    ' |
    paste -sd'+' |
    bc
