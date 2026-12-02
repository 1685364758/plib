#!/usr/bin/env bash
set -e

# 定位项目根目录，确保在任何路径下执行该脚本都不会找不到素材
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_ROOT"

TARGET_DIR="$PROJECT_ROOT/target"
AIRSDK_DIR=$HOME/apps/AIRSDK_Linux # 换成你的AIR SDK真实路径
JAVA_HOME=$HOME/apps/graalvm-25 # 换成你的JDK真实路径
PATH=$JAVA_HOME/bin:$PATH
KEYSTORE=cert.p12 # 自己打包的话换成自己的证书文件

mkdir -p "$TARGET_DIR"

$AIRSDK_DIR/bin/adt \
    -package -target apk-captive-runtime -arch armv8 \
    -storetype pkcs12 -keystore $KEYSTORE \
    $TARGET_DIR/BFE_ZHT_arm64_Fix.apk application.xml BannedfromEquestria.swf icons

echo "构建完成: $TARGET_DIR/BFE_ZHT_arm64_Fix.apk"