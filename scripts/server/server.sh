#!/bin/bash
set -e

# the path to the directory where the RAID array will be moutned
dir_raid="/mnt/raid"

echo "$(date) [server.sh] updating repository index..."
./update_repository_index.sh
echo "$(date) [server.sh] updating repository index done"

echo "$(date) [server.sh] setting WiFi power saving..."
./set_wifi_powersave.sh
echo "$(date) [server.sh] setting WiFi power saving done"

# set up RAID
echo "$(date) [server.sh] setting RAID..."
./set_raid.sh "$dir_raid"
echo "$(date) [server.sh] setting RAID done"

# set up build tools
echo "$(date) [server.sh] setting build tools..."
./set_build_tools.sh
echo "$(date) [server.sh] setting build tools done"
