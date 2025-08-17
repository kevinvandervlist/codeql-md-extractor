#!/bin/sh

set -eu

exec "${CODEQL_EXTRACTOR_MD_ROOT}/tools/${CODEQL_PLATFORM}/extractor" \
        extract \
        --file-list "$1" \
        --source-archive-dir "$CODEQL_EXTRACTOR_MD_SOURCE_ARCHIVE_DIR" \
        --output-dir "$CODEQL_EXTRACTOR_MD_TRAP_DIR"