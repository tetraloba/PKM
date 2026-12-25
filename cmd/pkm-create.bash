#!/bin/bash
#TODO check the number of arguments.
title=$1
now=$(date '+%Y%m%d-%H%M%S')
filename="${now}_${title}.md"

#TODO check if the file is already exist.

cat <<EOF > "${filename}"
---
title: "${title}"
created: ${now}
tags:
---

EOF

