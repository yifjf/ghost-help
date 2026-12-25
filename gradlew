- name: Set up Java
  uses: actions/setup-java@v4
  with:
    distribution: temurin
    java-version: '17'

- name: Generate Gradle wrapper
  run: gradle wrapper --gradle-version 8.9

- name: Build APK
  run: ./gradlew --no-daemon :app:assembleDebug

- name: Upload APK
  uses: actions/upload-artifact@v4
  with:
    name: GhostHelp-debug-apk
    path: app/build/outputs/apk/debug/app-debug.apk
    if-no-files-found: error