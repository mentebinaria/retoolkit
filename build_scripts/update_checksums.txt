#!/bin/bash

src="$1"

cd "$src"
find . -type f -exec md5sum {} +;
cd -

