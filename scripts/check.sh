#!/bin/sh
# Runs every check a change must pass. Usage: scripts/check.sh
set -eu
cd "$(dirname "$0")/.."

fail=0
guard() {
  if matches=$(grep -rnE "$2" lib/features); then
    echo "Rule broken: $1"
    echo "$matches"
    fail=1
  fi
}
guard 'use D or Palette instead of a color literal' 'Color\(($|[[:space:]]*0x)'
guard 'change state through a named AppState method' '\.commit\(\)'
# Only lib/app and main.dart wire implementations; inner layers see interfaces.
if matches=$(grep -rnE "^import '[^']*data/" lib/core lib/domain lib/state lib/widgets lib/features); then
  echo "Rule broken: only lib/app and main.dart may import lib/data"
  echo "$matches"
  fail=1
fi
if matches=$(grep -rnE "^import '[^']*(domain|state|features|widgets)/" lib/core); then
  echo "Rule broken: lib/core must not import outer layers"
  echo "$matches"
  fail=1
fi
[ "$fail" -eq 0 ]
dart run tool/feature_cycles.dart

dart format --output=none --set-exit-if-changed lib test tool
flutter analyze
flutter test

# The sync Worker (worker/): its tests run locally on Miniflare with D1.
[ -d worker/node_modules ] || (cd worker && npm ci)
(cd worker && npm run typecheck && npm test)

# The website (apps/, packages/): type check, lint and a static build.
[ -d node_modules ] || pnpm install --frozen-lockfile
pnpm check
pnpm build
