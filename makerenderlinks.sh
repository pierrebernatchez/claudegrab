#!/bin/bash
set -euo pipefail
#
# Reinsert symbolic links in all -tableaux, -gp, -rst, and -pdfs subidrectories.
#
REFERSUBSTRING="renderall"
REFERINGNAME="${REFERSUBSTRING}.sh"
# populate all the .tableaux directories with a renderall.sh
SAMPLENAME="sample${REFERSUBSTRING}-tableaux.sh"
DIRPATTERN='*-tableaux'

find . -path "${DIRPATTERN}" -type d | while read -r dir; do
    (cd "$dir" && ln -sf "../../${SAMPLENAME}" "${REFERINGNAME}" )
done

# populate all the .gp directories with a renderall.sh
SAMPLENAME="sample${REFERSUBSTRING}-gp.sh"
DIRPATTERN='*-gp'

find . -path "${DIRPATTERN}" -type d | while read -r dir; do
    (cd "$dir" && ln -sf "../../${SAMPLENAME}" "${REFERINGNAME}" )
done

# populate all the .rst directories with a renderall.sh
SAMPLENAME="sample${REFERSUBSTRING}.sh"
DIRPATTERN='*-rst'

find . -path "${DIRPATTERN}" -type d | while read -r dir; do
    (cd "$dir" && ln -sf "../../${SAMPLENAME}" "${REFERINGNAME}" )
done

# populate all the .pdfs directories with a renderunit.sh, a wrapunit.sh, and a vp.sh
REFERSUBSTRING="renderunit"
REFERINGNAME="${REFERSUBSTRING}.sh"
SAMPLENAME="sample${REFERSUBSTRING}.sh"
DIRPATTERN='*-pdfs'
find . -path "${DIRPATTERN}" -type d | while read -r dir; do
    (cd "$dir" && ln -sf "../../${SAMPLENAME}" "${REFERINGNAME}" )
done

# populate all the .pdfs directories with a renderunit.sh
REFERSUBSTRING="wrapunit"
REFERINGNAME="${REFERSUBSTRING}.sh"
SAMPLENAME="sample${REFERSUBSTRING}.sh"
find . -path "${DIRPATTERN}" -type d | while read -r dir; do
    (cd "$dir" && ln -sf "../../${SAMPLENAME}" "${REFERINGNAME}" )
done
    
REFERINGNAME="vp.sh"
SAMPLENAME="sampleviewpdf.sh"
find . -path "${DIRPATTERN}" -type d | while read -r dir; do
    (cd "$dir" && ln -sf "../../${SAMPLENAME}" "${REFERINGNAME}" )
done
    
