#!/usr/bin/env bash
set -euo pipefail

case "$RUNNER_ARCH" in
X64) arch=amd64 ;;
ARM64) arch=arm64 ;;
*)
	echo "::error::Unsupported runner architecture: $RUNNER_ARCH"
	exit 1
	;;
esac

binary="container-structure-test-linux-$arch"
release="https://github.com/GoogleContainerTools/container-structure-test/releases/download/$STRUCTURE_TEST_VERSION"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
curl -sSfL --retry 3 -o "$tmp_dir/$binary" "$release/$binary"
curl -sSfL --retry 3 -o "$tmp_dir/checksums.txt" "$release/checksums.txt"
(cd "$tmp_dir" && grep " $binary\$" checksums.txt | sha256sum -c -)
chmod +x "$tmp_dir/$binary"

"$tmp_dir/$binary" test --image "$IMAGE" --config "$CONFIG_FILE"
