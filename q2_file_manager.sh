#!/bin/bash
#script:q2_file_manager.sh
#desctiption:Menu driven fiel and directory manager

while true
do
	echo"-------------------"
	echo"File Manager Menu "
	echo"1.Create file "
	echo"2.Delete file"
	echo"3.Create directory"
	echo"4.Delete Directory"
	echo"5.List Files and  Directoryies"
	echo"6.Exit"
	echo"------------------"

	echo -n "enter your choice:"
	read choice
	case $choice in
		1)
		   echo -n "enter file name:"
		   read fname
		  touch  "$fname"
		  echo "file Created"
		  ;;
		2)
		  echo -n "enter file Name:"
		  read fname
		  rm -f "$fname"
		  echo "file deleted"
		  ;;
		3)
		  echo -n "enter directory Name:"
		  read dname
		  mkdir "$dname"
		  echo "Directory created."
		  ;;
		4)
		  echo -n "enter Directory name:"
		  read dname
		  rmdir "$dname"
		  echo "Directory Deleted"
		  ;;
		5)
		  echo "Listing contents:"
		  ls -l
		  ;;
		6)
		  echo "exiting.."
		  exit 0
		  ;;
		*)
		  echo "Invalid choice! Try Again"
		  ;;
	esac
done
