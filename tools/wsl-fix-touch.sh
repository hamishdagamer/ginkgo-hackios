#!/bin/bash
# Put the FT8719 touch driver back into the WSL XNU tree's build.
set -e
X=/root/hackios/xnu-src/xnu-8796.121.2

grep -q 'redwood_ft8719.c' "$X/bsd/conf/files" || \
	sed -i 's|^bsd/dev/redwood_novatek.c\tstandard$|bsd/dev/redwood_novatek.c\tstandard\nbsd/dev/redwood_ft8719.c\tstandard|' "$X/bsd/conf/files"

grep -q 'redwood_ft8719_init();' "$X/bsd/dev/redwood_input.c" || \
	sed -i 's|^\tredwood_novatek_init();$|\tredwood_novatek_init();\n\tredwood_ft8719_init();|' "$X/bsd/dev/redwood_input.c"

echo "=== conf/files ==="
grep -n 'redwood_ft8719\|redwood_novatek' "$X/bsd/conf/files"
echo "=== redwood_input.c ==="
grep -n 'redwood_ft8719_init\|redwood_novatek_init' "$X/bsd/dev/redwood_input.c"
echo "=== header ==="
grep -n 'redwood_ft8719_init' "$X/bsd/sys/redwood_input.h"
