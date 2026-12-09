#!/bin/bash

app=uzdoom.app

# SIGN_OPTS="--options=runtime"
SIGN_OPTS=""
SIGN_ID="-"

# FIXME: Add networking? Consider having a non-networking build if people want a more secure build
SIGN_OPTS="$SIGN_OPTS --entitlements ../src/posix/osx/zdoom.entitlements"

find ${app}/Contents/Frameworks -type f -name "*.dylib" -print0 | while IFS= read -r -d '' file; do
  codesign --remove-signature "$file"
  codesign --force $SIGN_OPTS -s "$SIGN_ID" "$file"
done

/usr/bin/codesign --force --deep $SIGN_OPTS -s "$SIGN_ID" ${app} -v
