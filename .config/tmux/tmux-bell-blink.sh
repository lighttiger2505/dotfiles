#!/bin/sh
# Animate the bell indicator with an 8-frame moon phase cycle, one frame per second.
# All frames are the same width to keep the tab from jittering.
case $(( $(date +%s) % 8 )) in
  0) printf '🌑' ;;
  1) printf '🌒' ;;
  2) printf '🌓' ;;
  3) printf '🌔' ;;
  4) printf '🌕' ;;
  5) printf '🌖' ;;
  6) printf '🌗' ;;
  7) printf '🌘' ;;
esac
