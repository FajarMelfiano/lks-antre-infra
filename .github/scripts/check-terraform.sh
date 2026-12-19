#!/usr/bin/env bash
# fmt + validate without touching the remote state. DO NOT MODIFY.
set -uo pipefail
terraform fmt -check -recursive || { echo "FAIL: run terraform fmt -recursive"; exit 1; }
terraform init -backend=false -input=false >/dev/null || { echo "FAIL: terraform init"; exit 1; }
terraform validate -no-color || { echo "FAIL: terraform validate"; exit 1; }
echo "PASS: terraform fmt and validate"
