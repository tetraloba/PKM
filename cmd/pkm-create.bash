#!/bin/bash
#TODO check the number of arguments.
title=$1
timestamp_iso8601=$(date '+%Y-%m-%dT%H:%M:%S+09:00')
timestamp_short=$(date -d ${timestamp_iso8601} '+%Y%m%d-%H%M%S')
filename="${timestamp_short}_${title}.md"

#TODO check if the file is already exist.

cat <<EOF > "${filename}"
---
title: "${title}"
created: ${timestamp_iso8601}
tags:
---

EOF

if command -v code >/dev/null 2>&1; then
    code -g ${filename}:6:1
    exit
fi

if command -v vim >/dev/null 2>&1; then
    vim +6 ${filename}
    exit
fi
