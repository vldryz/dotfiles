#!/bin/zsh -f
set -euo pipefail
# launchd runs this as root. Only use tools on the system volume.
export PATH=/usr/bin:/bin
[[ -x /usr/bin/jq ]] || { print -u2 'This setup requires macOS with /usr/bin/jq'; exit 1; }

mode=${1:-apply}
case "$mode" in
    apply|remove|check) ;;
    *) print -u2 "Usage: $0 [apply|check|remove]"; exit 2 ;;
esac

# Right Command → Return, Right Option → backward Delete.
pairs="[
  {\"HIDKeyboardModifierMappingSrc\":$((0x7000000E7)),\"HIDKeyboardModifierMappingDst\":$((0x700000028))},
  {\"HIDKeyboardModifierMappingSrc\":$((0x7000000E6)),\"HIDKeyboardModifierMappingDst\":$((0x70000002A))}
]"

read_map() {
    local raw
    raw=$(hidutil property --matching "$1" --get UserKeyMapping) || return 1
    # Refuse ambiguous results instead of replacing several different maps.
    [[ $(grep -c 'UserKeyMapping' <<< "$raw") == 1 ]] || return 1
    if [[ "$raw" == *'(null)' ]]; then
        print '[]'
    else
        sed '1d; 2s/^.*UserKeyMapping *//' <<< "$raw" |
            plutil -convert json -o - -- - |
            jq -ceS 'map({HIDKeyboardModifierMappingSrc: (.HIDKeyboardModifierMappingSrc | tonumber),
                         HIDKeyboardModifierMappingDst: (.HIDKeyboardModifierMappingDst | tonumber)})'
    fi
}

# Handle the built-in keyboard first. Other keyboards may have their own maps.
keyboards=$(hidutil list --matching keyboard --ndjson | jq -sc '
    map(select(.type == "service" and .PrimaryUsagePage == 1 and .PrimaryUsage == 6))
    | sort_by(."Built-In" != true)[]
    | {PrimaryUsagePage, PrimaryUsage, VendorID, ProductID, LocationID, Product, Transport}
    | with_entries(select(.value != null))')
[[ -n "$keyboards" ]] || { print -u2 'No keyboard found'; exit 1; }

for keyboard in "${(@f)keyboards}"; do
    current=$(read_map "$keyboard") || { print -u2 "Cannot read key map for $keyboard"; exit 1; }
    desired=$(jq -ceS --argjson pairs "$pairs" --arg mode "$mode" '
        if $mode == "remove" then . - $pairs
        elif ($pairs - .) == [] then .
        else
            map(select(.HIDKeyboardModifierMappingSrc as $src |
                all($pairs[]; .HIDKeyboardModifierMappingSrc != $src))) + $pairs
        end' <<< "$current")
    if [[ "$mode" == check ]]; then
        [[ "$current" == "$desired" ]] || { print -u2 "Missing key mappings on $keyboard"; exit 1; }
        print "Both mappings active on $(jq -r '.Product // "keyboard"' <<< "$keyboard")"
    elif [[ "$current" != "$desired" ]]; then
        hidutil property --matching "$keyboard" --set "{\"UserKeyMapping\":$desired}" >/dev/null
        actual=$(read_map "$keyboard")
        jq -e --argjson desired "$desired" 'sort == ($desired | sort)' <<< "$actual" >/dev/null ||
            { print -u2 "Key map verification failed for $keyboard"; exit 1; }
    fi
done
