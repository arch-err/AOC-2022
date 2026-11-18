#!/usr/bin/env bash

p(){ paste -sd+;}
aocurl -s https://adventofcode.com/2022/day/1/input |
    p|sed s/++/\\n/g|bc|sort -n|tail -3|p|bc
