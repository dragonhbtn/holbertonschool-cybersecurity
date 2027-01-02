#!/bin/bash
awk -F: '$1 != "root" && $3 < 1000 && $7 ~ /(^|\/)(ba)?sh$/ { print $1 }' /etc/passwd
