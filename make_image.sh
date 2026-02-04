#!/bin/bash

set -e

echo ImageBuilder 

make info || sh -c ./setup.sh && make info

echo Config
echo "* Debug=$DEBUG"
echo "* PROFILE=$PROFILE"
echo "* FILES=$FILES"
echo "* PACKAGES=$PACKAGES"

if [[ "$(pwd)" != "/builder" ]]; then
  echo This action assumes that the imagebuilder docker image default folder is '/builder' but found:
  pwd
  exit -1
fi

if [[ "$DEBUG" == "1" ]]; then
  pwd
  echo ====== ./files ==
  ls -la $FILES
  echo ====== set ======
  set
  echo ====== .config ==
  cat .config
  echo ====== end ======
fi

sed -f config.sed -i .config

make image \
  PROFILE="$PROFILE" \
  FILES="$FILES" \
  PACKAGES="$PACKAGES"

echo Cleanup...
ls -lah bin/targets/*/*/*

mv -v bin/targets/*/*/* bin
rm -rf bin/targets

echo Done:
ls -lah bin/
