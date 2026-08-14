#!/bin/sh
set -e

# Build the project
make
test -x tcu_muxer

# Simulate an unrelated object file; clean must not delete it.
touch unrelated.o
make clean
test ! -e tcu_muxer
test -f unrelated.o

rm -f unrelated.o
echo "PASS"
