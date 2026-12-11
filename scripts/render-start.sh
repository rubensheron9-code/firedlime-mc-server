#!/usr/bin/env bash
set -euo pipefail

: "${PORT:=10000}"
export SERVER_PORT="${PORT}"
export ENABLE_AUTOPAUSE="false"
export ENABLE_AUTOSTOP="false"

# FiredLime: sync WordPress admins into ops.json (op level 4) on every boot.
# Route 1 (primary): raw.githubusercontent.com JSON in this repo - reachable
#   from Render with no bot filter in the way.
# Route 2: authenticated REST /wp-json/fo/v1/admins with basic auth (env
#   WP_SYNC_USER / WP_SYNC_PASS) - can be blocked by the site's bot filter.
# Route 3: plain /?fo_admins=1.
# If all fail the server boots with the ops.json it already has.
fetch_admins() {
  local out=""
  out="$(curl -fsS --max-time 20 'https://raw.githubusercontent.com/rubensheron9-code/firedlime-mc-server/main/fo-admins.json' 2>/dev/null \
    | sed -n 's/.*"admins"[[:space:]]*:[[:space:]]*\[\(.*\)\].*/\1/p' \
    | tr -d ' "' || true)"
  if [ -z "${out}" ] && [ -n "${WP_SYNC_USER:-}" ] && [ -n "${WP_SYNC_PASS:-}" ]; then
    out="$(curl -fsS --max-time 20 -u "${WP_SYNC_USER}:${WP_SYNC_PASS}" -A 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131' 'https://firedlime.rf.gd/wp-json/fo/v1/admins' 2>/dev/null | tr -d '"' || true)"
  fi
  if [ -z "${out}" ]; then
    out="$(curl -fsS --max-time 20 -A 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131' 'https://firedlime.rf.gd/?fo_admins=1' 2>/dev/null \
      || wget -qO- -T 20 -U 'Mozilla/5.0' 'https://firedlime.rf.gd/?fo_admins=1' 2>/dev/null || true)"
  fi
  printf '%s' "${out}"
}

FO_ADMINS="$(fetch_admins)"
if [ -n "${FO_ADMINS}" ] && [[ "${FO_ADMINS}" != *"<"* ]] && [[ "${FO_ADMINS}" != *" "* ]] && [[ "${FO_ADMINS}" =~ ^[A-Za-z0-9_,]+$ ]]; then
  export OPS="${FO_ADMINS}"
  echo "FiredLime: ops synced from WordPress: ${OPS}"
else
  echo "FiredLime: WordPress admin sync unavailable this boot, keeping existing ops.json"
fi

exec /image/scripts/start "$@"
