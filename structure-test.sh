#!/usr/bin/env bash
set -euo pipefail

case "$RUNNER_ARCH" in
X64) arch=amd64 version=$AMD64_VERSION sha256=$AMD64_SHA256 ;;
ARM64) arch=arm64 version=$ARM64_VERSION sha256=$ARM64_SHA256 ;;
*)
	echo "::error::Unsupported runner architecture: $RUNNER_ARCH"
	exit 1
	;;
esac

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
binary="$tmp_dir/container-structure-test"
curl -sSfL --retry 3 -o "$binary" \
	"https://github.com/GoogleContainerTools/container-structure-test/releases/download/$version/container-structure-test-linux-$arch"
echo "$sha256  $binary" | sha256sum --check
chmod +x "$binary"

"$binary" test --image "$IMAGE" --config "$CONFIG_FILE"
