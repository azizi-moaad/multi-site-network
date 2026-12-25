#!/usr/bin/env bash
# Replace passwords, hashes and the VPN key in exported configs.
# Run from the configs folder: bash sanitize.sh
sed -i -E \
  -e 's/^(enable secret).*/\1 <SECRET>/' \
  -e 's/^(username [^ ]+ .*(secret|password)).*/\1 <SECRET>/' \
  -e 's/^([[:space:]]*password).*/\1 <SECRET>/' \
  -e 's/^(crypto isakmp key) [^ ]+ /\1 <PSK> /' \
  ./*.txt
