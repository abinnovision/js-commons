#!/bin/bash
#MISE description="Install dependencies and the git hooks"
set -euo pipefail

yarn install

# Git hooks run through hk (.config/hk.pkl).
hk install --mise
