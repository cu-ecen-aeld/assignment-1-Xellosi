#!/bin/sh

if [ $# -lt 2 ]; then
	echo "Usage: $0 <filesdir> <searchstr>"
	exit 1
fi

filesdir=$1
shift
searchstr=$*

if [ ! -d "$filesdir" ]; then
	echo "Error: $filesdir is not a directory"
	exit 1
fi

filecount=$(find "$filesdir" -type f | wc -l | tr -d ' ')
matchcount=$(grep -R -F -- "$searchstr" "$filesdir" 2>/dev/null | wc -l | tr -d ' ')

echo "The number of files are ${filecount} and the number of matching lines are ${matchcount}"
