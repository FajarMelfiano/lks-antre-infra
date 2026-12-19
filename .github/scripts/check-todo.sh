#!/usr/bin/env bash
# DO NOT MODIFY.
if grep -RIn "TODO" --include="*.tf" --include="deploy.yml" . ; then echo "FAIL: unresolved TODO"; exit 1; fi
echo "PASS: no TODO left"
