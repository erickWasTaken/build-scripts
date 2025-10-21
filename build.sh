#!/bin/bash

echo "::IN BUILD.SH::"

warnings="-Wno-writable-strings -Wno-format-security -Wno-deprecated-declarations -Wno-switch -Wno-unused-result"
include="-Iextern -Iextern/glad/include"
linx="-Lextern/GLFW/lib"
buildpath="builds"

if [[ "$(uname)" == "Linux" ]]; then
    echo "running on lOnix"
    libs="-lGL -l:libglfw3.a -lm"
    filename=linux
    read -p "enter executable name :" filename
fi

if [ -d $buildpath ]; then
    echo "build path found"
else
    mkdir $buildpath
fi

clang++ $include -g src/**.cpp $linx $libs $warnings -o$filename 
mv $filename $buildpath
