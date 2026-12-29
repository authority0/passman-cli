#!/bin/bash

forbidden=".private"

if [[ $# != 1 || ! -d $1 || $1 == $forbidden ]]; then 
	echo "$0 [bank folder]"
	exit
fi

read -p "are you sure you want to encrypt $1 (y or N) : " option

if [[ ${option,,} -ne "y" ]]; then
	exit
fi

(
	#prevent leaking data through history
	unset HISTFILE

	#encrypt directory and shred and wipe all data within the folders and sub folders also clears name metadata and variable history because of the sub shell
	tar -czf - $1 | age -R public.txt -o "${1%/}".tar.gz.age && find $1 -depth -type f -exec shred -vuz --remove=wipe {} + && find $1 -mindepth 1 -depth -type d -exec bash -c 'mv "$1" "$(dirname "$1")/$(printf "%0*d" ${#1} $RANDOM)"' _ {} \; 2>/dev/null && NEW_ROOT="$(dirname "$1")/$(printf "%0*d" ${#TARGET} $RANDOM)" && mv $1 $NEW_ROOT && rm -rf $NEW_ROOT && unset NEW_ROOT;
)
