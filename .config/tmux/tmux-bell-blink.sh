#!/bin/sh
# Animate the bell icon with a 3-frame expanding "ripple" cycle, one frame per second.
# All frames are padded to the same width to keep the tab from jittering.
case $(( $(date +%s) % 3 )) in
  0) printf '  🔔  ' ;;
  1) printf ' (🔔) ' ;;
  2) printf '((🔔))' ;;
esac
