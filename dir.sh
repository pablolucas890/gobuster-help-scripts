#!/bin/bash

echo "Usage: ./dir.sh "
echo "  https://url.com"
echo "  block_errors<true|false>"
echo "  method<GET|POST>"
echo "  tipe_of_file<api|digits|web|wordpress|laravel|all|joomla>"
echo "  block_status<200,201,202,203,204,205,206,300,301,302,303,304,305,306,307,401,402| NULL>"
echo "  length<NULL|8989,98989>"

if [[ "$4" == "api" ]]; then
  FILE=~/Security/SecLists/Discovery/Web-Content/api/all.txt
elif [[ "$4" == "web" ]]; then
  FILE=~/Security/SecLists/Discovery/Web-Content/combined_directories.txt
elif [[ "$4" == "wordpress" ]]; then
  FILE=~/Security/SecLists/Discovery/Web-Content/CMS/wordpress.fuzz.txt
elif [[ "$4" == "laravel" ]]; then
  FILE=~/Security/SecLists/Discovery/Web-Content/CMS/trickest-cms-wordlist/laravel-all-levels.txt
elif [[ "$4" == "joomla" ]]; then
  FILE=~/Security/SecLists/Discovery/Web-Content/URLs/urls-joomla-3.0.3.txt
elif [[ "$4" == "digits" ]]; then
  FILE=~/Security/SecLists/digits.txt
else
  FILE=~/Security/SecLists/Discovery/all.txt
fi

if [[ "$2" == "true" ]]; then
  EXIT="/dev/null"
else
  EXIT="/dev/stdout"
fi

STATUS="100"
if [[ "$6" != "NULL" ]]; then
  LEN="--exclude-length $6"
fi
if [[ "200" != *"$5"* ]]; then
  STATUS+=",200"
fi

if [[ "201" != *"$5"* ]]; then
  STATUS+=",201"
fi

if [[ "202" != *"$5"* ]]; then
  STATUS+=",202"
fi

if [[ "203" != *"$5"* ]]; then
  STATUS+=",203"
fi

if [[ "204" != *"$5"* ]]; then
  STATUS+=",204"
fi

if [[ "205" != *"$5"* ]]; then
  STATUS+=",205"
fi

if [[ "206" != *"$5"* ]]; then
  STATUS+=",206"
fi

if [[ "300" != *"$5"* ]]; then
  STATUS+=",300"
fi

if [[ "301" != *"$5"* ]]; then
  STATUS+=",301"
fi

if [[ "302" != *"$5"* ]]; then
  STATUS+=",302"
fi

if [[ "303" != *"$5"* ]]; then
  STATUS+=",303"
fi

if [[ "304" != *"$5"* ]]; then
  STATUS+=",304"
fi

if [[ "305" != *"$5"* ]]; then
  STATUS+=",305"
fi

if [[ "306" != *"$5"* ]]; then
  STATUS+=",306"
fi

if [[ "307" != *"$5"* ]]; then
  STATUS+=",307"
fi

if [[ "401" != *"$5"* ]]; then
  STATUS+=",401"
fi

if [[ "402" != *"$5"* ]]; then
  STATUS+=",402"
fi

gobuster dir \
        -u $1 \
        -w $FILE \
        -s $STATUS \
        --status-codes-blacklist "" \
        -t 50 -e \
        $LEN \
        -m $3 -k 2>$EXIT
