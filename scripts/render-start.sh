#!/usr/bin/env bash
set -euo pipefail

: "${PORT:=10000}"
export SERVER_PORT="${PORT}"
export ENABLE_AUTOPAUSE="false"
export ENABLE_AUTOSTOP="false"

# FiredLime: sync WordPress admins into ops.json (op level 4) on every boot.
# The site endpoint /?fo_admins=1 returns a plain comma-separated list of admin
# usernames. If the fetch fails for any reason the server still boots with the
# ops.json it already has.
FO_ADMINS="$(curl -fsS --max-time 20 -A 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131' 'https://firedlime.rf.gd/?fo_admins=1' 2>/dev/null \
  || wget -qO- -T 20 -U 'Mozilla/5.0' 'https://firedlime.rf.gd/?fo_admins=1' 2>/dev/null || true)"
if [ -n "${FO_ADMINS}" ] && [[ "${FO_ADMINS}" != *"<"* ]] && [[ "${FO_ADMINS}" != *" "* ]] && [[ "${FO_ADMINS}" =~ ^[A-Za-z0-9_,]+$ ]]; then
  export OPS="${FO_ADMINS}"
  echo "FiredLime: ops synced from WordPress: ${OPS}"
else
  echo "FiredLime: WordPress admin sync unavailable this boot, keeping existing ops.json"
fi

exec /image/scripts/start "$@"
