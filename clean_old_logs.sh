#!/bin/bash
path=$1
days=$2

if [[ $# != 2 ]]
then
	echo -e "Instruction: start this script by \"./clean_old_logs.sh ARG1 ARG2\".\nARG1 is the path to the directory, where *.log are located.\nARG2 is days since last changes in file."    
	exit 0
fi

if ! [[ -d $path ]]
then
	echo -e "$path is not a directory. Please input a path to the directory." 
	exit 0
fi

if ! [[ $days =~ ^[0-9]+$ ]]
then
	echo "Second argument is invalid -->($days)<--. Please input a positive real value (>=0)."
	exit 0
fi

path="${path%/}/*.c"


lines=$(find $path -mtime +$days | wc -l)
if [[ $lines > 0 ]]
then
	find $path -mtime +$days
	echo -e "These files are gonna be deleted. Are you sure to proceed? (y/n)"

	read confirmation
	confirmation=${confirmation,,}
	if [[ $confirmation == "y" || $confirmation == "yes" ]]
	then
		find $path -mtime +$days -print0 | xargs -0 -i rm -fv {}
		echo -e "Files have been deleted."
	else
		echo -e "Nothing is done."
fi
else
	echo -e "No files have been found. Exiting"
fi
#echo -e "$path"
