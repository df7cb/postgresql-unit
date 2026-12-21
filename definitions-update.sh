#!/bin/sh

set -eux

UPSTREAM_DEFINITIONS="../units/definitions.units"

cp $UPSTREAM_DEFINITIONS .
cp definitions.units definitions.units.patched
patch definitions.units.patched < definitions.units.patch
vi definitions.units.patched*
diff -u --label definitions.units definitions.units --label definitions.units.patched definitions.units.patched > definitions.units.patch || :
./load-units.pl
./dump-units.sh
