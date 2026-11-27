#!/usr/bin/env bash
# KLEP iOS: Simulator .app derlemesi (ad-hoc imzalı, arm64). ios_build girdisi bunu çağırır:
#   -f ios_build='bash $GITHUB_WORKSPACE/scripts/build/klep_ios.sh' -f ios_app_path=build/Build/Products/Debug-iphonesimulator/KLEP.app
# Çalışma klasörü: klep-ios deposunun kökü (project.yml burada). Xcode projesi XcodeGen ile üretilir.
set -euo pipefail
command -v xcodegen >/dev/null || brew install -q xcodegen
xcodegen generate
b() { xcodebuild -project KLEP.xcodeproj -scheme KLEP -configuration Debug \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath build \
  -skipPackagePluginValidation -skipMacroValidation EXCLUDED_ARCHS=x86_64 "$@" build; }
# İmzasız derlemede Keychain yazılamıyor (entitlement yok), oturum saklanamıyor ve giriş
# "E-posta doğrulaması" uyarısıyla geri dönüyor. Bu yüzden önce yerel (ad-hoc, "-") imzayla derle;
# o başarısız olursa eski imzasız derlemeye düş.
b CODE_SIGN_IDENTITY=- CODE_SIGN_STYLE=Manual DEVELOPMENT_TEAM= PROVISIONING_PROFILE_SPECIFIER= \
  CODE_SIGNING_REQUIRED=YES CODE_SIGNING_ALLOWED=YES AD_HOC_CODE_SIGNING_ALLOWED=YES \
  || { echo "KLEP: ad-hoc imzalı derleme başarısız, imzasız derleniyor" >&2; b CODE_SIGNING_ALLOWED=NO; }
