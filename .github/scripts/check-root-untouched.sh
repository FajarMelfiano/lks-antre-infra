#!/usr/bin/env bash
# main.tf, variables.tf and outputs.tf of the root module must not change. DO NOT MODIFY.
sha256sum --quiet -c .github/classroom/root.sha256 && echo "PASS: root module untouched" || { echo "FAIL: root module files were modified"; exit 1; }
