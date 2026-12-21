#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
git submodule update --init upstream
git -C upstream archive HEAD Smart_Home_back/src/main/java smartHome-front | tar --skip-old-files -x
