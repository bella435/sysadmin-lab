#!/bin/bash
DIR="$HOME/testlogs"

if [ ! -d "$DIR" ]; then
    echo "Directory $DIR does not exist."
    exit 1
fi

find "$DIR" -name "*.log" -mtime +7 -print -delete
