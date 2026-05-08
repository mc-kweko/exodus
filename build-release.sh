#!/bin/bash
# EXODUS App Optimized Release Build Script
# This script builds an optimized release APK with maximum code shrinking and resource optimization

set -e

echo "🚀 EXODUS App - Optimized Release Build"
echo "=========================================="

# Build configurations
SUPABASE_URL="https://ucgvxwsdtjfctasdrsyo.supabase.co"
SUPABASE_ANON_KEY="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVjZ3Z4d3NkdGpmY3Rhc2Ryc3lvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgyMTc3MTEsImV4cCI6MjA5Mzc5MzcxMX0.hacx9g1gPgZCcgFXSSu7EuIw7HUkqo0JPduvCr4PRr0"

echo "✓ Cleaning previous builds..."
flutter clean

echo "✓ Getting dependencies..."
flutter pub get

echo "✓ Running code generation..."
flutter pub run build_runner build --release

echo "✓ Running analysis..."
flutter analyze

echo "✓ Building optimized release APK..."
flutter build apk \
  --release \
  --split-per-abi \
  --dart-define=SUPABASE_URL=$SUPABASE_URL \
  --dart-define=SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY \
  --tree-shake-icons

echo ""
echo "📊 Build Complete! APKs created in: build/app/outputs/flutter-apk/"
echo ""
echo "Analyzing APK sizes..."
if [ -d "build/app/outputs/flutter-apk" ]; then
  ls -lh build/app/outputs/flutter-apk/*.apk | awk '{print $9, "(" $5 ")"}'
fi

echo ""
echo "✅ Release build successful!"
echo "💡 Tip: Use 'adb install build/app/outputs/flutter-apk/app-arm64-v8a-release.apk' to install"
