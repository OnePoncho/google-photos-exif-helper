#!/bin/bash

find . -name "*.json" | while read json_file; do

  echo ${json_file%.supplemental-*.json}
  media_file=${json_file%.supplemental-*.json}

  if [[ ! -f "$media_file" ]]; then
    echo "Skipping, $media_file not found"
    continue
  fi

  timestamp=$(tr '\n' ' ' < ${json_file} | grep -o '"photoTakenTime".\+"timestamp": .[0-9]\+.' | grep -o '[0-9]*')
  echo "${media_file}: ${timestamp}"

  if [[ -n "$timestamp" ]]; then
    datetime=$(date -jf "%s" "$timestamp" '+%Y:%m:%d %H:%M:%S')
    echo "${timestamp} to ${datetime}"     
    
    exiftool -overwrite_original \
    -DateTimeOriginal="$datetime" \
    -CreateDate="$datetime" \
    -ModifyDate="$datetime" \
    "$media_file"

    else
      echo "No photoTakenTime found in $json_file"
    fi 
    
  done
