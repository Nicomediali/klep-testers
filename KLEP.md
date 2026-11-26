# KLEP test turları

Kurulum: sırlar ARTIFACT_PASSPHRASE, CLAUDE_CODE_OAUTH_TOKEN, SOURCE_REPO_TOKEN, KLEP_TEST_ACCOUNTS
(`{"zeynep": {...}, "ayse": {...}}`). iOS ve tablet personaları `klep_account` ile bu iki hesabı
ve aynı cihaz kimliğini paylaşır (personas.json).

Kullanımı az tutmak için: tek persona, `-f model=haiku`.

## Android (tek persona, ucuz)
```
gh workflow run agent-testers.yml --ref claude/project-thread-cvctko -f source_repo=nicomediali/klep-ios -f ref=claude/project-thread-cvctko -f app_dir=. -f app_id=com.klepapp.android -f android_build=true -f apk_path=test-apk/KLEP-android.apk -f android_personas=zeynep -f ios_personas=none -f brief=briefs/klep.md -f model=haiku
```

## iOS (tek persona, ucuz)
```
gh workflow run agent-testers.yml --ref claude/project-thread-cvctko -f source_repo=nicomediali/klep-ios -f ref=ios-ilk-surum -f app_dir=. -f app_id=com.klepapp.ios -f android_personas=none -f ios_personas=elif -f brief=briefs/klep.md -f model=haiku -f ios_build='bash $GITHUB_WORKSPACE/scripts/build/klep_ios.sh' -f ios_app_path=build/Build/Products/Debug-iphonesimulator/KLEP.app
```
iPad için `ios_personas=deniz` (öğrenci, iPad Air) ya da `selin` (veli, iPad mini).

## Sonuçlar
`bash scripts/collect.sh <run id>` (Git Bash, özel anahtar bu PC'de).
