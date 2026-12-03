#!/bin/sh
set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

trap 'rm -rf "$1"; rmdir "$(dirname "$1")" 2>/dev/null || true' EXIT

git clone "https://github.com/$1.git" "$1"
echo "Clone successful"

docker build -t "$2" "$1"
echo "Build succeeded"

docker push "$2"
echo "Push succeeded"
