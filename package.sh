#!/bin/bash

# NOT FINAL, TODO move more of build_core.yml "Package macOS" job into here

# Run this in build directory

app=uzdoom.app

mkdir -p ${app}/Contents/Frameworks
cp -L $(brew --prefix sdl3)/lib/libSDL3.dylib ${app}/Contents/Frameworks/libSDL3.dylib
cp $(brew --prefix molten-vk)/lib/libMoltenVK.dylib ${app}/Contents/Frameworks/
dylibbundler -ns -of -cd -b \
  -x ./${app}/Contents/MacOS/uzdoom \
  -d ./${app}/Contents/Frameworks \
  -p @executable_path/../Frameworks/

# Workaround for duplicate LC_PATH command error
install_name_tool -delete_rpath @executable_path/../Frameworks/ ${app}/Contents/MacOS/uzdoom

xattr -cr ${app}

../sign.sh
