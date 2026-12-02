#!/usr/bin/env bash

# set -x

# Show the Logical and Physical Ringer Switch State
# idempotent and (attempts to be) transparent
# 0: Ringer off
# 1: Ringer on


activator send switch-on.com.a3tweaks.switch.ringer ;
LOGICAL_RINGER_ON="$?" ;

activator send libactivator.audio.reset-ringer-state ;

activator send switch-on.com.a3tweaks.switch.ringer ;
PHYSICAL_RINGER_ON="$?" ;

activator send libactivator.audio.reset-ringer-state ;

[[ "$LOGICAL_RINGER_ON" -ne "$PHYSICAL_RINGER_ON" ]] && activator send switch-flip.com.a3tweaks.switch.ringer ; 


# echo "logical:  $LOGICAL_RINGER_ON" ;
# echo "physical: $PHYSICAL_RINGER_ON" ;

echo -n "logical:  " ; [[ $LOGICAL_RINGER_ON -eq 0 ]] && echo "off" || echo "on" ;

echo -n "physical: " ; [[ $PHYSICAL_RINGER_ON -eq 0 ]] && echo "off" || echo "on"