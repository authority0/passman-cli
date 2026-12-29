if [[ $# -ne 2 || ! -f $1 || ! -f $2 || $EUID -ne 0 ]]; then
	printf "$0 [bank encrypted file] [secret key]\n\tmake sure you are root!\n"
	exit
fi
(
	unset HISTFILE
	if [[ $(stat -c '%u' "$2") -eq 0 ]]; then 
		age -d -i $2 $1 | tar -xzf - && shred -vuz --remove=wipe $1
		exit
	fi
)
echo "file not owned by root reconfigure permissions to change the ownership of the private key file to root"
