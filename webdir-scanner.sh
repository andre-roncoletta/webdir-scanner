#!/bin/bash

# Variables for colors
# How to use: echo -e "${color}TEXT${reset}"
blue='\033[0;34m'
boldblue='\033[1;34m'
green='\033[0;32m'
boldgreen='\033[1;32m'
cyan='\033[0;36m'
boldcyan='\033[1;36m'
purple='\033[0;35m'
boldpurple='\033[1;35m'
red='\033[0;31m'
boldred='\033[1;31m'
boldwhite='\033[1;37m'
reset='\033[0m'

echo " "
echo -e "\033[1;37mWEBDIR-SCANNER v1.0${reset}"
echo "By Andre Roncoletta"
echo " "
echo "--------------------------------------------------"
echo " "

if [ $# -eq 3 ];then

	# TOOLS INFO CODE SESSION

	echo -e "${boldwhite}[+] EXECUTION INFO${reset}"
	echo -e " "
	echo -e "${boldwhite}START-TIME: ${reset}"$(date '+%_H:%M:%S %d/%m/%Y')
	echo -e "${boldwhite}URL:${reset} $1"
	echo -e "${boldwhite}WORDLIST:${reset} $2"
	echo -e "${boldwhite}WORDCOUNT:${reset}" $(wc -l $2 | cut -d " " -f1)
	echo -e "${boldwhite}USER-AGENT USED:${reset} $3"
	echo -e	" "
	echo "--------------------------------------------------"
	echo " "
        echo -e "${boldwhite}[+] ANALYZING HOST: $1${reset}"
	echo " "

	# CODE FOR THE DIR FINDER

	code200=0
	code30x=0
	code401=0
	code403=0

	for word in $(cat $2)
	do
		code=$(curl -s --connect-timeout 3 --max-time 8 --retry 2 --retry-delay 1 --retry-connrefused -o /dev/null -w "%{http_code}" -A "$3" $1/$word)

		if [ $code -eq 200 ]; then
                	echo -e "${boldgreen}CODE 200 - FOUND:${reset} $1/$word"
			((code200++))
        	elif [[ $code -eq 301 || $code -eq 302 || $code -eq 307 || $code -eq 308 ]]; then
                	redirectedstring=$(curl -s --connect-timeout 3 --max-time 8 --retry 2 --retry-delay 1 --retry-connrefused  -o /dev/null -w "%{redirect_url}" -A "$3" $1/$word)
			echo -e "${boldpurple}CODE $code - REDIRECTED:${reset} $1/$word -> $redirectedstring"
			((code30x++))
		elif [ $code -eq 401 ];then
			echo -e "${boldblue}CODE 401 - UNAUTHORIZED:${reset} $1/$word"
			((code401++))
		elif [ $code -eq 403 ];then
                        echo -e "${boldcyan}CODE 403 - FORBIDDEN:${reset} $1/$word"
        		((code403++))
		fi

		sleep "0.$((RANDOM % 5 + 1))"
	done

	echo " "
	echo "--------------------------------------------------"
	echo " "
	echo -e "${boldwhite}[+] FINAL SUMMARY${reset}"
	echo " "
	echo -e "${boldwhite}END-TIME:${reset}: "$(date '+%_H:%M:%S %d/%m/%Y')
	echo -e "${boldwhite}TOTAL URLs ANALYZED:${reset} $(wc -l $2 | cut -d " " -f1) URLs"
	echo -e "${boldgreen}TOTAL 200-FOUND:${reset} $code200				${boldpurple}TOTAL 301,302,307,308-REDIRECT:${reset} $code30x"
	echo -e "${boldblue}TOTAL 401-UNAUTHORIZED:${reset} $code401                          ${boldcyan}TOTAL 403-FORBIDDEN:${reset} $code403"

else
	echo -e "${boldred}[+] Usage error:${reset} Missing arguments!"
        echo -e "${boldwhite}Usage:${reset} ./webdir-scanner.sh URL WORDLIST USER-AGENT"
fi

