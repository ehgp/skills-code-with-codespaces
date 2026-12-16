#!/bin/bash
set -e
sudo apt-get update
sudo apt-get -y install sl
for rc in ~/.bashrc ~/.zshrc; do
  grep -qsF 'export PATH=$PATH:/usr/games' "$rc" || echo 'export PATH=$PATH:/usr/games' >> "$rc"
done
