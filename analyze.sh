#!/bin/bash

# Analyze authentication logs (auth.log).
# Count failed logins and display top failed usernames.

# Usage:
# ./analyze.sh <logfile>

# Validate required command-line arguments
if [ "$#" -ne 1 ]; then
	echo "Usage: ./analyze.sh <logfile>" >&2
	exit 1
fi

# Verify the argument is an existing regular file
if [ ! -f  "$1" ]; then
	echo "Error: file not found" >&2
	exit 1
fi

logfile="$1"
report_file="report.txt"

{
	count=$(grep -ic "failed" "$logfile")
	top=$(grep -i "failed" "$logfile" | cut -d ":" -f2 | sort | uniq -c | sort -nr | head -5 )

	echo "==== Login Failure Report===="
	echo "Generated: $(date)"
	echo
	echo "Top 5 Failed Logins by Username"
	echo "$top"
	echo
	echo "Failed login count: $count"

} | tee "$report_file"
