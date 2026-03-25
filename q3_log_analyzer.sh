#!/bin/bash
#script:q3_log_analyzer.sh
#description: Analyzea lgo file and display statistics

echo -n "enter log file name:"
read logfile

#checking if the file exists
if [!>-f "$logfile" ]
then 
     echo "File not found" 
     exit 1
fi
echo "Log file Analysis"

echo "Number of error entries:"
grep -i "error" "$logfile" 

echo "Number of warning entries"
grep -i "warning " "$logfile"

echo "Last 10 lines "
tail -10 "$logfile"
