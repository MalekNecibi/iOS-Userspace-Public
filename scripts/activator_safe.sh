#!/usr/bin/env bash

# if $$ ppid recurses up to Springboard.app
# echo error message explaining risk
# exit 1

BLOCKED="SpringBoard"

ps_="$(ps -eo 'pid,ppid,args')"

function ppid_tree {
    local pid ppid
    pid=${1:-$$}
    ppid="$(echo "${ps_}" | grep "^${pid}" | awk '{ print $2 }')"
    if [[ ${ppid} -eq 1 ]] ; then
        echo ${pid}
    else
        ppid_tree ${ppid}
    fi
}


echo "${ps_}" | grep "^$(ppid_tree)" | grep -q "${BLOCKED}" && {
    echo "Error: activator called from ${BLOCKED}" ;
    echo ;
    echo "activator $@" ;
    exit 42;
}
#echo abc
#echo xyz 1>&2

exec /usr/bin/activator.bin "$@"