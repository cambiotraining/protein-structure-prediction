#!/usr/env bash

set -euo pipefail

# Check if the script is being run from the `course_files` directory
if [ "$(basename "$PWD")" != "course_files" ]; then
  echo "Please run this script from the 'course_files' directory."
  exit 1
fi

# Download course files from Dropbox
wget -O course_files.zip "https://www.dropbox.com/scl/fo/b7rhfd62c0uhu79mcobzd/ANXpHLArA4vNY2dLRCk_m3I?rlkey=vpc4z0mhphiev6piqd31144d6&st=uzh7lmpa&dl=1"

unzip course_files.zip
rm course_files.zip