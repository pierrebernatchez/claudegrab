#!/bin/bash
set -euo pipefail
#
#
#
RED='\033[31m'
GREEN='\033[32m'
YELLOW='\033[33m'
BLUE='\033[34m'
RESET='\033[0m'


cat <<EOF | while read -r dir; do
g11-math
g12-advanced-functions
g12-calculus-and-vectors 
EOF
    (find $dir -name "renderunit.sh" -exec ls -g -G {} \; ) | (sort)
done
#
# Need a confirmation to continue here because it quite a long process of rendering first
# images, then .pdf files, for every unit.
# So we need to give the user a warning and a chance to bail here.
#
confirm() {
    local reply
    read -r -p "$1 [y/N] " reply </dev/tty
    case "$reply" in
        [yY][eE][sS]|[yY]) return 0 ;;
        *) return 1 ;;
    esac
}


if ! confirm "Render all images and PDFs for all units, appx 5 1/2 hours to complete. Continue?"; then
    echo -e "$0: ${RED}Aborted by user.${RESET}"
    exit 1
fi
#

cat <<EOF | while read -r dir; do
g11-math
g12-advanced-functions
g12-calculus-and-vectors 
EOF
    echo -e "$0: ${RED}rendering${RESET} $dir"				 
    (find $dir -name "renderunit.sh" -exec {} \; )
done
echo -e "$0: ${RED}done${RESET}"				 

