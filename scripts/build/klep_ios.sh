#!/usr/bin/env bash
# KLEP iOS: Simulator .app derlemesi (imzasız, arm64). ios_build girdisi bunu çağırır:
#   -f ios_build='bash $GITHUB_WORKSPACE/scripts/build/klep_ios.sh' -f ios_app_path=build/Build/Products/Debug-iphonesimulator/KLEP.app
# Çalışma klasörü: klep-ios deposunun kökü (project.yml burada). Xcode projesi XcodeGen ile üretilir.
set -euo pipefail
command -v xcodegen >/dev/null || brew install -q xcodegen
xcodegen generate
xcodebuild -project KLEP.xcodeproj -scheme KLEP -configuration Debug \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath build \
  -skipPackagePluginValidation -skipMacroValidation \
  EXCLUDED_ARCHS=x86_64 CODE_SIGNING_ALLOWED=NO build
