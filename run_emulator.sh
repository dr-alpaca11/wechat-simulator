#!/bin/bash
set -e
export JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home
export ANDROID_HOME="$HOME/Library/Android/sdk"
export ANDROID_SDK_ROOT="$HOME/Library/Android/sdk"
export PATH="$JAVA_HOME/bin:$ANDROID_SDK_ROOT/platform-tools:$ANDROID_SDK_ROOT/emulator:$PATH"

if ! adb devices | grep -q "emulator-"; then
  echo "正在启动 4GB 内存安卓模拟器 (medium_phone)..."
  nohup "$ANDROID_SDK_ROOT/emulator/emulator" -avd medium_phone -gpu host -netdelay none -netspeed full >/dev/null 2>&1 &
  adb wait-for-device
  while [ "$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" != "1" ]; do
    sleep 1
  done
fi

APK="/Users/Admin/.gemini/antigravity/scratch/jiandan-wechat/极简微信-v1.0.apk"
adb install -r "$APK"
adb shell am start -n com.jiandan.chat/.MainActivity
echo "「微信（极简版）」已在模拟器启动！"
