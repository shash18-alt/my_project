#!/usr/bin/env bash
INSTALLED=0
tools="git python3 verilator yosys make"
for tool in $tools
do
if comand -v $tool> /dev/null 2>&1
then
echo "INSTALLED  : tool"
INSTALLED=$((INSTALLED + 1))
else
echo "MISSING : tool"
fi
done

echo "$INSTALLED/5 tools installed."

