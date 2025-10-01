#!/bin/bash
# Simple files size calculator by IW Cyber Defence

# Check availiblity of bc tool
if ! command -v bc &> /dev/null; then
    echo "⚠️ Error: 'bc' command not found. Please install it with:"
    echo "   sudo apt install bc   # for Debian/Ubuntu"
    echo "   sudo yum install bc   # for CentOS/RHEL"
    exit 1
fi

# Split every line with [Enter] new line \n
IFS=$'\n'

# Select all files in only current directory & stored in array
files=($(find . -maxdepth 1 -type f))

# Initialize Variables for file's size and count
total_bytes=0
file_count=0

# expand array files and get size in bytes + add them and get the number of files
echo "🔍 Scanning files..."
for file in "${files[@]}"; do
        if [[ -f "$file" ]]; then
        size=$(stat -c%s "$file")
        total_bytes=$((total_bytes + size))
        ((file_count++))
    fi
done

# Converted bytes to MB and GB
mb=$(echo "scale=2; $total_bytes / 1024 / 1024" | bc)
gb=$(echo "scale=2; $total_bytes / 1024 / 1024 / 1024" | bc)

# Printing all values
echo ""
echo "----------------------------"
echo "📁 Total files : $file_count"
echo "📦 Total size : $total_bytes bytes"
echo "📦 Total size : $mb MB"
echo "📦 Total size : $gb GB"
echo "----------------------------"
echo ""

# Getting top sized 5 files % printing them
echo "📋 Top 5 largest files :"

find . -maxdepth 1 -type f -printf "%s|%p\n" | sort -nr | head -n 5 | while IFS='|' read -r size name; do
    size_mb=$(echo "scale=2; $size / 1024 / 1024" | bc)
    echo "$name - $size_mb MB"
done


# End 
