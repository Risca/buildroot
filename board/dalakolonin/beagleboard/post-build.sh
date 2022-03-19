#!/bin/sh

set -e
set -x

VERSION="$(grep 'MAGIC_MIRROR_VERSION = ' package/dalakolonin/magic-mirror/magic-mirror.mk | cut -d' ' -f3)"
echo "artifact_name=MagicMirror-${VERSION}" > "${TARGET_DIR}/etc/mender/artifact_info"

# Workaround for expired certs and openssl-1.0.x
rm -f "${TARGET_DIR}/etc/ssl/certs/DST_Root_CA_X3.pem"
rm -f "${TARGET_DIR}/usr/share/ca-certificates/mozilla/DST_Root_CA_X3.crt"
