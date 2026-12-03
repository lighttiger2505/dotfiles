#!/bin/sh
# Blink the bell icon once per second (even seconds: icon, odd seconds: blank of equal width).
if [ $(( $(date +%s) % 2 )) -eq 0 ]; then
  printf '🔔'
else
  printf '  '
fi
