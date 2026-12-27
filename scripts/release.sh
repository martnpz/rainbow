#!/usr/bin/env bash
# Copyright 2026 martnpz. All rights reserved.
# Use of this source code is governed by the Apache 2.0 license
# License that can be found in the LICENSE file.

set -euo pipefail
export PATH="$HOME/.blood/bin:$PATH"
cd "$(dirname "$0")/.."

version="${1:-$(git describe --tags --exact-match)}"
scripts/verify.sh

case "$(uname -s)" in
    Linux) os=linux ;;
    Darwin) os=macos ;;
    *)
        echo "Unsupported OS: $(uname -s)" >&2
        exit 1
        ;;
esac

case "$(uname -m)" in
    x86_64|amd64) arch=x86_64 ;;
    arm64|aarch64) arch=aarch64 ;;
    *)
        echo "Unsupported architecture: $(uname -m)" >&2
        exit 1
        ;;
esac

mkdir -p deploy
rm -f deploy/rainbow
blood build --release -o deploy/rainbow

asset="rainbow_${version}_${os}_${arch}.tar.gz"
tar -czf "deploy/$asset" -C deploy rainbow
rm -f deploy/rainbow

if command -v sha256sum >/dev/null 2>&1; then
    (cd deploy && sha256sum "$asset" > SHA256SUMS)
else
    (cd deploy && shasum -a 256 "$asset" > SHA256SUMS)
fi

echo "Built deploy/$asset"
cat "deploy/SHA256SUMS"
