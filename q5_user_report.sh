#!/bin/bash

#script:q5_user_report.sh
#description:Generates user account and security report 

echo"user Account Report"

echo"total no of user:"
wc -1 </etc/passwd

echo "currently logged in user:"
who

echo "users with /bin/bash shell:"
grep "/bin/bash" /etc/passwd

echo "Report completed"

