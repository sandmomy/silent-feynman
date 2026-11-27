#!/bin/sh
set -eu
cat .vercel-transfer/parts/part*.txt > /tmp/shawarma-v12.b64
base64 -d /tmp/shawarma-v12.b64 > /tmp/shawarma-v12.zip
unzip -t /tmp/shawarma-v12.zip
mkdir -p public /tmp/shawarma-v12
unzip -q /tmp/shawarma-v12.zip -d /tmp/shawarma-v12
cp -R /tmp/shawarma-v12/shawarma_v12_vercel_deploy/. public/
find public -type f
