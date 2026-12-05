#!/usr/bin/env bash
# Toggle system audio / microphone for the Noctalia screen recorder.
# Usage: rec-audio.sh system|mic|status
# Maps two on/off switches onto the plugin's audio_source setting
# (none | default_output | default_input | both). Applies to the next recording.
key='plugin_settings."noctalia/screen_recorder".audio_source'
cur=$(noctalia msg config-get "$key" | tr -d "'\"")
sys=0; mic=0
case "$cur" in default_output) sys=1;; default_input) mic=1;; both) sys=1; mic=1;; esac
case "${1:-status}" in
  system) sys=$((1-sys));;
  mic)    mic=$((1-mic));;
esac
if   [ $sys = 1 ] && [ $mic = 1 ]; then new=both
elif [ $sys = 1 ]; then new=default_output
elif [ $mic = 1 ]; then new=default_input
else new=none; fi
[ "$new" != "$cur" ] && noctalia msg config-set "$key" "\"$new\"" >/dev/null
on() { [ "$1" = 1 ] && echo on || echo off; }
notify-send -a "Screen recorder" -i media-record "Recording audio" "System audio: $(on $sys)   ·   Mic: $(on $mic)"
