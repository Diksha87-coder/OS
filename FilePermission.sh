#!/bin/bash

echo "This is the third file" > file3.txt

file="file3.txt"

if [ ! -f "$file" ]; then
    echo "The file '$file' does not exist."
    exit 1
fi

if [ -r "$file" ] && [ -w "$file" ] && [ -x "$file" ]; then
    echo "The file '$file' has read, write, and execute permissions."
else
    echo "The file '$file' does not have all permissions."

    [ ! -r "$file" ] && echo "Missing read permission."
    [ ! -w "$file" ] && echo "Missing write permission."
    [ ! -x "$file" ] && echo "Missing execute permission."
fi
