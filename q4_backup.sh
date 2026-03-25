#!/bin/bash
 
#script:q4_backup.sh
#Description: Creates a backup of a directory with timestamp

echo -n "enter Source Directory"
read source

echo -n "Enter Destination directory:"
read Destination

#checking if source  exits or not 
if [! -d "$source"]
then 
     echo "Source directory does not exists"
     exit 1
fi 

#creating destination if not exists
mkdir -p "$Destination"

#create timestamp
timestamp=$(date +"%Y%m%d_%H%M%S")

backup_name="backup_$timestamp"

cp -r "$source" "$Destination/$backup_name"

echo "backup completed Successfully"
echo "Backup location: $Destination/$backup_name"
