#!/bin/bash
hour=$(date +%H)
if [ "$hour" -ge 16 ] || [ "$hour" -lt 8 ]; then
  echo "#[fg=#ffff00] $(date +'%I:%M %p') "
else
  echo "#[fg=#9399b2] $(date +'%I:%M %p') "
fi
