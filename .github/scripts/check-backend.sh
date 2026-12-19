#!/usr/bin/env bash
# DO NOT MODIFY.
f=backend.tf
grep -q 'backend "s3"' $f || { echo "FAIL: S3 backend not configured"; exit 1; }
grep -Eq 'bucket *= *"lks-antre-tfstate-[a-z0-9-]+"' $f || { echo "FAIL: state bucket must be lks-antre-tfstate-<city-name>"; exit 1; }
grep -Eq 'key *= *"lks-antre/terraform.tfstate"' $f || { echo "FAIL: state key must be lks-antre/terraform.tfstate"; exit 1; }
grep -Eq 'encrypt *= *true' $f || { echo "FAIL: state encryption disabled"; exit 1; }
echo "PASS: remote backend configured"
