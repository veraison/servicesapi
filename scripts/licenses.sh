#!/bin/bash
# Copyright 2026 Contributors to the Veraison project.
# SPDX-License-Identifier: Apache-2.0

# Usage: licenses.sh <package> [<package> ...]
# Prints a CSV of the licenses of each package's dependencies.

set -e

if [ $# -eq 0 ]; then
  echo "usage: $0 <package> [<package> ...]" >&2
  exit 2
fi

TOOLS_BIN="$(cd "$(dirname "$0")/.." && pwd)/tools-bin"
GOLICENSES="${TOOLS_BIN}/go-licenses"

[ -x "${GOLICENSES}" ] || GOBIN="${TOOLS_BIN}" go install github.com/google/go-licenses@v2.0.1

for module in "$@"
do
  echo ">> retrieving licenses [ ${module} ]"
  "${GOLICENSES}" csv "${module}"
done
