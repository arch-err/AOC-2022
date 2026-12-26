#!/usr/bin/env bash


W_SIZE=14
multiply() {
	while read lines; do
		yes -- "$lines" | head -"${#lines}"
	done
}

window() {
	while read idx line; do
		echo $line | sed -E "s|.{$((idx-1))}(.{$W_SIZE}).*|\1|"
	done | grep -vE ".{$((1+W_SIZE))}"
}

index() {
	read -r blob <&3
	while read line; do
		grep -boF "$line" <<<$blob |
		sed "s|:.*|+$W_SIZE|"
	done
}


rm i; mkfifo i
# cat ../1/sample.txt |
aocurl -s https://adventofcode.com/2022/day/6/input |
	tee \
	>(
		exec>/dev/null
		cat>i
	) |
	multiply |
	nl |
	window |
	while read line; do
		fold -w1 <<<$line |
			sort |
			uniq -c |
			paste -sd' ' |
			grep -vE "[2-9]" |
			sed -E "s/\s|1|//g" |
			sed "s|.*|$line|"
	done |
	index 3<i |
	head -1 |
	bc
