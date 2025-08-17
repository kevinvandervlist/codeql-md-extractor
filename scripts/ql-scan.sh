#!/bin/bash

CODEQL_REPOSITORY_PATH="${CODEQL_REPOSITORY_PATH:-$HOME/.codeql/codeql-ql}"
CODEQL_SUITE="ql/src/example.ql"

if which codeql >/dev/null; then
  CODEQL_BINARY="codeql"
fi

$CODEQL_BINARY database create \
    --language md --overwrite \
    --search-path extractor-pack \
    /tmp/md-db

$CODEQL_BINARY database analyze \
    --format=sarif-latest \
    --additional-packs "ql" \
    --search-path extractor-pack \
    --output=md.sarif \
    /tmp/md-db \
    $CODEQL_SUITE

$CODEQL_BINARY bqrs decode /tmp/md-db/results/kevinvandervlist/md-queries/example.bqrs
