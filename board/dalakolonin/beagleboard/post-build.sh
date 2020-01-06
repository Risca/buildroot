#!/bin/sh

set -e
set -x

VERSION="$(grep 'MAGIC_MIRROR_VERSION = ' package/dalakolonin/magic-mirror/magic-mirror.mk | cut -d' ' -f3)"
echo "artifact_name=MagicMirror-${VERSION}" > "${TARGET_DIR}/etc/mender/artifact_info"
