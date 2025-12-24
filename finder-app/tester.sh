#!/bin/sh

if [ $# -lt 2 ]; then
	echo "Usage: $0 <numfiles> <writestr> [writedir]"
	exit 1
fi

numfiles=$1
writestr=$2
writedir=${3:-/tmp/aeld-data}
username=$(cat conf/username.txt)

rm -rf "$writedir"
mkdir -p "$writedir"
if [ $? -ne 0 ]; then
	echo "Error: Could not create directory $writedir"
	exit 1
fi

i=1
while [ $i -le "$numfiles" ]; do
	./writer.sh "$writedir/${username}${i}.txt" "$writestr"
	if [ $? -ne 0 ]; then
		echo "Error: writer.sh failed for file $writedir/${username}${i}.txt"
		exit 1
	fi
	i=$((i + 1))
done
