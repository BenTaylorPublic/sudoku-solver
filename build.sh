#!/bin/bash
set -e
cd "$(dirname "$0")"
# Project dependencies (eslint, typescript) are needed by the build
npm ci
# Always runs the latest published version of bengular
npx --yes bengular@latest build --prod
