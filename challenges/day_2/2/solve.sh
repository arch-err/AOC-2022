#!/usr/bin/env bash

aocurl -s https://adventofcode.com/2022/day/2/input |
    tr 'ABC' '123' |
    sed -E '
	s|(.) Y|\1+3|
        s|(.) X|(\1+1)%3+1|
        s|(.) Z|\1%3+7|
    ' |
    paste -sd'+' |
    bc



