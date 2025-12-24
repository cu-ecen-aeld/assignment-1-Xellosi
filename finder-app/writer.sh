#!/bin/sh

if [ $# -lt 2 ]; then
	echo "Usage: $0 <writefile> <writestr>"
	exit 1
fi

writefile=$1
shift
writestr=$*
dirpath=$(dirname "$writefile")

if [ ! -d "$dirpath" ]; then
	mkdir -p "$dirpath"
	if [ $? -ne 0 ]; then
		echo "Error: Could not create directory $dirpath"
		exit 1
	fi
fi

printf '%s' "$writestr" > "$writefile"
if [ $? -ne 0 ]; then
	echo "Error: Could not write to $writefile"
	exit 1
fi
