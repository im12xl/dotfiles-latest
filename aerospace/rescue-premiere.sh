#!/bin/bash
# Send Premiere's floating panels to the iPad (or main screen if iPad isn't connected), then tile them.
# Panels = Premiere windows without a .prproj title; the main project window stays put.
A=/opt/homebrew/bin/aerospace
visible=$($A list-workspaces --monitor all --visible --format '%{workspace}|%{monitor-name}')
target=$(echo "$visible" | grep -i sidecar | cut -d'|' -f1)
[ -z "$target" ] && target=$(echo "$visible" | grep -i V3L6W | cut -d'|' -f1)
$A list-windows --all --format '%{window-id}|%{app-name}|%{window-title}|%{workspace}' \
  | grep -i premiere | grep -v '\.prproj' | cut -d'|' -f1,4 \
  | while IFS='|' read -r id ws; do
      [ "$ws" != "$target" ] && $A move-node-to-workspace --window-id "$id" "$target"
      $A layout --window-id "$id" tiling
    done
$A flatten-workspace-tree --workspace "$target" 2>/dev/null
