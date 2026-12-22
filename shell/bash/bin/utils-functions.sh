#!/bin/bash

source "$(dirname -- "${BASH_SOURCE[0]}")/utils-ui.sh"

###########
# Utils Functions
# Shared commands and checks for shell scripts.
###########

# Printing and executing commands
# --------------------------------

# Usage: cmdPrintAndDo <command>
function cmdPrintAndDo() {
    printf '%bRUNNING >%b' "$BLUE_BG" "$BLUE"
    printf ' %q' "$@"
    printf '%b\n\n' "$RESET"

    "$@"
}

# Usage: cmdPrintOnly <command>
function cmdPrintOnly() {
    printf '%bTO RUN >%b' "$BLUE_BG" "$BLUE"
    printf ' %q' "$@"
    printf '%b\n\n' "$RESET"
}


# Checks
# --------------------------------

# Usage: doFolderExist <directory>
function doFolderExist() {
    if [ ! -d "$1" ]; then
        styleError "Folder '$1' not found"
        exit 1
    fi
}

# Usage: doFileExist <file>
function doFileExist() {
    if [ ! -f "$1" ]; then
        styleError "File '$1' not found"
        exit 1
    fi
}

# Usage: isUnderSitesFolder
function isUnderSitesFolder() {
    local sites current
    sites=$(CDPATH= cd -P -- "$HOME/Sites" && pwd -P) || {
        styleError "Sites folder not found: $HOME/Sites"
        exit 1
    }
    current=$(pwd -P) || exit 1

    if [[ $sites == / || ( $current != "$sites" && $current != "$sites/"* ) ]]; then
        styleError "You are not under $HOME/Sites."
        exit 1
    fi
}

# Usage: isInGitProject
function isInGitProject() {
    if [ "$(git rev-parse --is-inside-work-tree 2>/dev/null)" != "true" ]; then
        styleError "You are not in a Git project."
        exit 1
    fi
}

# Usage: haveCommandExec <command>
function haveCommandExec() {
    if ! command -v "$1" >/dev/null 2>&1; then
        styleError "Command '$1' not found. Please install it first."
        exit 1
    fi
}
