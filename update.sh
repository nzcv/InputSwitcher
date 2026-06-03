#!/bin/bash
DIR=${DIR:-~/.InputSwitcher}
echo $DIR
if [ ! -d "$DIR" ]; then
    mkdir -p $DIR
fi
sed -e "s/SRC_DIR/${DIR//\//\\/}/g" launch.plist > InputSwitcher.plist
cp InputSwitcher.plist ~/Library/LaunchAgents/InputSwitcher.plist

# check bin not exists, to build
if [ ! -f "$DIR/quiet" ]; then
    echo "${BLUE}Building ..."
    xcrun -sdk macosx swiftc run.swift -o $DIR/quiet
fi

launchctl bootout gui/$(id -u) ~/Library/LaunchAgents/InputSwitcher.plist 2>/dev/null || true
launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/InputSwitcher.plist
