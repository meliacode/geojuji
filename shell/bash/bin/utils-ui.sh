#!/bin/bash

###########
# Utils UI
# Colors and messages shared by terminal scripts.
###########

# Colors for terminal output
# @url: https://www.tldp.org/HOWTO/Bash-Prompt-HOWTO/x329.html
# --------------------------------

# Reset all styles after a message.
RESET="\033[0m"

# Text color, reverse background, and underline prefixes.
PCOLOR="\033[0;"
PBG="\033[7;"
PUL="\033[4;"

# BLUE is cyan, PINK is magenta; BG reverses colors and UL underlines.
BLUE="${PCOLOR}36m"
BLUE_BG="${PBG}36m"
BLUE_UL="${PUL}36m"

YELLOW="${PCOLOR}33m"
YELLOW_BG="${PBG}33m"
YELLOW_UL="${PUL}33m"

GREEN="${PCOLOR}32m"
GREEN_BG="${PBG}32m"
GREEN_UL="${PUL}32m"

RED="${PCOLOR}31m"
RED_BG="${PBG}31m"
RED_UL="${PUL}31m"

PINK="${PCOLOR}35m"
PINK_BG="${PBG}35m"
PINK_UL="${PUL}35m"


# Messages
# --------------------------------

# Usage: styleError <message>
function styleError() {
    printf '%b%s%b %b%s%b\n' "${RED_UL}" "ERROR:" "$RESET" "${RED}" "$*" "$RESET"
}

# Usage: styleWarn <message>
function styleWarn() {
    printf '%b%s%b %b%s%b\n' "${YELLOW_UL}" "WARNING:" "$RESET" "${YELLOW}" "$*" "$RESET"
}

# Usage: styleInfo <message>
function styleInfo() {
    printf '%b%s%b %b%s%b\n' "${BLUE_UL}" "INFO:" "$RESET" "${BLUE}" "$*" "$RESET"
}

# Usage: styleSuccess <message>
function styleSuccess() {
    printf '%b%s%b %b%s%b\n' "${GREEN_UL}" "SUCCESS:" "$RESET" "${GREEN}" "$*" "$RESET"
}


# Titles for section
# --------------------------------

# Usage: styleTitle <message>
function styleTitle() {
    printf '\n%b%-50s%b\n' "$YELLOW_BG" "" "$RESET"
    printf '%b %-48s %b\n' "$YELLOW_BG" "$1" "$RESET"
    printf '%b%-50s%b\n\n' "$YELLOW_BG" "" "$RESET"
}

# Usage: styleSubtitle <message>
function styleSubtitle() {
    printf '\n%b %-48s %b\n\n' "$YELLOW_BG" "$1" "$RESET"
}
