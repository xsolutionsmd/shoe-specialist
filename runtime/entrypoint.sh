#!/bin/sh
set -eu
rev="${GIT_SHA:-${APP_REVISION:-unknown}}"
printf '{"revision":"%s"}\n' "$rev" > /tmp/version.json
exec nginx -g 'daemon off;'
