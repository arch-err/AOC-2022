#!/usr/bin/env bash

aocurl -s https://adventofcode.com/2022/day/1/input |
    paste -sd+ |
    sed 's|++|\n|g' |
    bc |
    sort -n |
    tail -3 |
    paste -sd+ |
    bc
