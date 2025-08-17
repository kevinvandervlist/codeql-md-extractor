@echo off

type NUL && "%CODEQL_DIST%\codeql" database index-files ^
    --include=*.md ^
    --include=*.markdown ^
    --size-limit=5m ^
    --language md ^
    -- ^
    "%CODEQL_EXTRACTOR_MD_WIP_DATABASE%"

exit /b %ERRORLEVEL%