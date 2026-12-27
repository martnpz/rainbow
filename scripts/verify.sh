#!/usr/bin/env bash
# Copyright 2026 martnpz. All rights reserved.
# Use of this source code is governed by the Apache 2.0 license
# License that can be found in the LICENSE file.

set -euo pipefail
export PATH="$HOME/.blood/bin:$PATH"
cd "$(dirname "$0")/.."
blood check
blood lint
blood test
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
blood build -o "$tmp/rainbow"
