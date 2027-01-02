#!/bin/bash
user="${1:-junior}"
file="/etc/sudoers.d/junior"
printf '%s ALL=(ALL) /usr/bin/systemctl restart apache2, /usr/bin/journalctl\n' "$user" > "$file"
chmod 0440 "$file"
visudo -cf "$file" || { rm -f "$file"; exit 1; }
