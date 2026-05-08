# EXODUS App - Optimized Release Build Script (PowerShell)
# This script builds an optimized release APK with maximum code shrinking and resource optimization

Write-Host "🚀 EXODUS App - Optimized Release Build" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

# Build configurations
$SUPABASE_URL = "https://ucgvxwsdtjfctasdrsyo.supabase.co"
$SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVjZ3Z4d3NkdGpmY3Rhc2Ryc3lvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgyMTc3MTEsImV4cCI6MjA5Mzc5MzcxMX0.hacx9g1gPgZCcgFXSSu7EuIw7HUkqo0JPduvCr4PRr0"

Write-Host "✓ Cleaning previous builds..." -ForegroundColor Yellow
flutter clean

Write-Host "✓ Getting dependencies..." -ForegroundColor Yellow
flutter pub get

Write-Host "✓ Running analysis..." -ForegroundColor Yellow
flutter analyze --no-fatal-infos

Write-Host "✓ Building optimized release APK..." -ForegroundColor Yellow
flutter build apk `
  --release `
  --split-per-abi `
  --dart-define="SUPABASE_URL=$SUPABASE_URL" `
  --dart-define="SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY" `
  --tree-shake-icons

Write-Host ""
Write-Host "📊 Build Complete!" -ForegroundColor Green
Write-Host "APKs created in: build/app/outputs/flutter-apk/" -ForegroundColor Cyan
Write-Host ""

# Display APK sizes
Write-Host "Analyzing APK sizes..." -ForegroundColor Yellow
if (Test-Path "build/app/outputs/flutter-apk") {
  Get-ChildItem "build/app/outputs/flutter-apk" -Filter "*.apk" | ForEach-Object {
    $sizeMB = [math]::Round($_.Length / 1MB, 2)
    Write-Host "$($_.Name): $sizeMB MB" -ForegroundColor Cyan
  }
}

Write-Host ""
Write-Host "✅ Release build successful!" -ForegroundColor Green
Write-Host "💡 Tip: Use 'adb install build/app/outputs/flutter-apk/app-arm64-v8a-release.apk' to install" -ForegroundColor Magenta
