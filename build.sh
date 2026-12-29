#!/bin/bash

shopt -s nullglob

cd scripts

for c_file in *.c; do
	gcc $c_file -o ${c_file%??}.bin
done

cd ../

mv scripts/*.bin "$(pwd)/"
