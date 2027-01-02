#!/bin/bash
for user in $(awk -F: '$3 >= 1000 {print $1}' /etc/passwd); do
  for g in $(id -nG "$user" 2>/dev/null); do
    [[ $g =~ ^(disk|docker|shadow)$ ]] && echo "$user:$g"
  done
done
