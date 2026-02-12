#!/bin/bash
echo "Usage: ./dns.sh domain.com"
gobuster dns -d $1 -w ~/Security/SecLists/Discovery/DNS/subdomains-top1million-110000.txt -t 50
