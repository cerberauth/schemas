#!/usr/bin/env bash
# Copy identity-provider-data's schemas/ at a given ref into schemas/identity-provider/<version>/ here.
# Run manually when the schemas change.
# Usage: schemas/identity-provider/sync-version.sh draft/2024-09 [ref]   (ref defaults to origin/main)
set -euo pipefail
cd "$(dirname "$0")/../.."

version="${1:?usage: sync-version.sh <version> [ref]}"
ref="${2:-origin/main}"

git -C .identity-provider-data-src fetch --tags -q
mkdir -p "schemas/identity-provider/$version"
git -C .identity-provider-data-src archive "$ref" schemas | tar -x -C "schemas/identity-provider/$version" --strip-components=1
echo "synced $ref -> schemas/identity-provider/$version"
