#!/usr/bin/env bash
set -euo pipefail
echo '=== START M02 ==='
git clone --depth 1 https://github.com/frappe/hrms hrms-src
git clone --depth 1 --branch version-15 https://github.com/frappe/frappe frappe-src
cd hrms-src
git rev-parse --short HEAD
grep -n "__version__" hrms/__init__.py
head -3 license.txt
grep -n "scheduler_events\|website_generators\|doc_events" hrms/hooks.py
ls hrms/hr/doctype | grep -cE "job|interview|offer|onboard"
grep -rn "frappe-dependencies" -A3 pyproject.toml
echo '=== END M02 ==='
