#!/usr/bin/env bash

set -u

TITLE="Pomodoro"
REMINDER_TITLE="Reminder"

FOCUS=1320
SAVE=60
RECALL=60
REST=240
REST_WARNING=60

HEALTH_MESSAGES=(
    "Drink some water."
    "Stand up and stretch."
    "Take a deep breath."
)

FOCUS_MESSAGES=(
    "Focus on the task at hand."
    "Are you using your time well?"
    "Make progress, not excuses."
)

MESSAGES=("${HEALTH_MESSAGES[@]}" "${FOCUS_MESSAGES[@]}")

START_MODE="focus"
while getopts "m:" opt; do
    START_MODE=$OPTARG
done

cleanup() {
    printf '\n'
    exit 0
}
trap cleanup INT TERM

last=""
remind() {
    local -n pool=$1
    local message

    while :; do
        message=${pool[RANDOM % ${#pool[@]}]}
        [[ $message != "$last" ]] && break
    done

    last=$message
    notify-send "$REMINDER_TITLE" "$message"
}

countdown() {
    local total=$(( $1 )) mid_pool=${2:-} end_pool=${3:-} fired=0
    local end=$(( SECONDS + total + 1 )) left

    while (( SECONDS < end )); do
        left=$(( end - SECONDS - 1 ))

        if [[ -n $mid_pool ]] && (( ! fired && left <= total / 2 )); then
            fired=1
            remind "$mid_pool"
        fi

        if [[ -n $end_pool ]] && (( left == 0 )); then
            remind "$end_pool"
            end_pool=""
        fi

        printf '\rTime remaining: %02d:%02d' "$((left / 60))" "$((left % 60))"
        sleep 1
    done

    printf '\033[1A\r\033[K'
}

phase() {
    local label=$1 seconds=$2 notice=$3 mid_pool=${4:-} end_pool=${5:-}

    notify-send "$TITLE" "$notice"
    echo "$label"
    countdown "$seconds" "$mid_pool" "$end_pool"
}

focus_cycle() {
    phase "Focus time 1."    "$FOCUS / 2"         "Focus time phase 1."                    MESSAGES MESSAGES
    phase "Recall time 1."   "$RECALL"            "Focus time is up. Recall time phase 1."
    phase "Focus time 2."    "$FOCUS / 2"         "Focus time phase 2."                    MESSAGES MESSAGES
    phase "Save time."       "$SAVE"              "Focus time is up. Save context."
    phase "Recall time 2."   "$RECALL"            "Save time is up. Recall time phase 2."
}

rest_cycle() {
    phase "Rest time."       "$REST"              "Recall time is up. Rest."               HEALTH_MESSAGES
    phase "Rest time."       "$REST_WARNING"      "Rest ends in 1 minute."
}

[[ $START_MODE == rest ]] && rest_cycle

while true; do
    focus_cycle
    rest_cycle
done
