#!/bin/sh

set -eu

"${CODEQL_DIST}/codeql" database index-files \
    --prune="**/*.testproj" \
    --include-extension=.md \
    --include-extension=.markdown \
    --size-limit=5m \
    --language=md \
    --working-dir=.\
    "$CODEQL_EXTRACTOR_MD_WIP_DATABASE"

exec "${CODEQL_DIST}/codeql" database index-files \
    --prune="**/*.testproj" \
    --include-extension=.md \
    --include-extension=.markdown \
    --size-limit=5m \
    --language=yaml \
    --working-dir=.\
    "$CODEQL_EXTRACTOR_MD_WIP_DATABASE"