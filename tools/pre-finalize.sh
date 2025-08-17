#!/bin/bash

set -eu

"$CODEQL_DIST/codeql" database index-files \
    "--include=**/*.md" \
    "--include=**/*.markdown" \
    --size-limit=5m \
    --language md \
    -- \
    "$CODEQL_EXTRACTOR_MD_WIP_DATABASE"