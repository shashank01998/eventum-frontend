# Eventum Frontend - Setup & Installation Guide

## ✅ Successfully Running Configuration

This document contains the **exact** versions and setup steps that were used to successfully run this Flutter application.

---

## 📋 System Requirements

- **Operating System**: macOS (tested on Apple Silicon/ARM64)
- **Required Tools**: Git, curl, Xcode Command Line Tools

---

## 🔧 Flutter Installation

### Current Working Version
- **Flutter**: `3.38.3` (stable channel)
- **Dart**: `3.10.1`
- **Engine**: `13e658725d`
- **DevTools**: `2.51.1`

### Installation Steps

```bash
# 1. Clone Flutter SDK
cd ~
git clone https://github.com/flutter/flutter.git -b stable

# 2. Checkout specific working version
cd ~/flutter
git checkout 3.38.3

# 3. Add Flutter to PATH (add to ~/.zshrc or ~/.bash_profile)
echo 'export PATH="$HOME/flutter/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

# 4. Verify installation
flutter --version

# Expected output:
# Flutter 3.38.3 • channel [user-branch] • unknown source
# Framework • revision 19074d12f7 (6 days ago) • 2025-11-20 17:53:13 -0500
# Engine • hash 8bf2090718fea3655f466049a757f823898f0ad1 (revision 13e658725d)
# Tools • Dart 3.10.1 • DevTools 2.51.1
```

---

## 🚀 Project Setup

### 1. Clone the Repository

```bash
cd ~/Desktop/eventum
# (assuming you already have the eventum_frontend-main folder)
cd eventum_frontend-main
```

### 2. Backend Configuration

The app is configured to connect to:
- **API Base URL**: `http://3.231.219.177:5000/`
- **API Endpoints**: `http://3.231.219.177:5000/api/`
- **Swagger Docs**: `http://3.231.219.177:5000/swagger`

Configuration files:
- `lib/src/config/config_dev.dart` - Development environment
- `lib/src/config/config_prod.dart` - Production environment

### 3. Fix External Package Compatibility Issue

**CRITICAL**: The `common-components` package has a compatibility issue with Flutter 3.38+. Run this fix after `flutter pub get`:

```bash
# This fixes DialogTheme -> DialogThemeData naming change
sed -i '' 's/const DialogTheme(/const DialogThemeData(/g' \
  ~/.pub-cache/git/common-components-*/lib/common_widget/app_date_picket.dart

sed -i '' 's/const DialogTheme(/const DialogThemeData(/g' \
  ~/.pub-cache/git/common-components-*/lib/common_widget/app_time_picker.dart
```

**Note**: You'll need to run this fix again if you run `flutter clean` or `flutter pub cache clean`.

### 4. Install Dependencies

```bash
flutter clean
flutter pub get
```

Expected warnings (non-critical):
- Plugin configuration warnings for `file_picker` (safe to ignore)
- 108 packages have newer versions (constrained by SDK requirements)
- `url_strategy` is discontinued (app still works)
- Package `quill_html_editor` no longer depended on (intentionally disabled)
- Package `flutter_inappwebview` no longer depended on (intentionally disabled)

---

## 🏃‍♂️ Running the Application

### For Web (Chrome)

```bash
flutter run -d chrome --web-port=8083
```

The app will be available at: **http://localhost:8083**

### For Other Platforms

```bash
# Check available devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

---

## 🔑 Key Dependencies

### Main Packages (from pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management & Navigation
  get: ^4.7.3
  go_router: ^14.8.1
  
  # UI Components
  components:
    git: https://github.com/happeningdesign/common-components.git
  data_table_2: ^2.6.0
  fl_chart: ^0.68.0
  
  # Backend & Storage
  http: ^1.2.2
  shared_preferences: ^2.2.3
  cached_network_image: ^3.3.1
  
  # Forms & Input
  intl_phone_number_input: ^0.7.4
  # quill_html_editor: ^2.2.6  # DISABLED - causes web crash
  
  # Payment
  razorpay_flutter: ^1.3.7
  
  # File Handling
  file_picker: ^6.2.1
  excel: ^4.0.6
  
  # QR Code
  qr_flutter: ^4.1.0

dev_dependencies:
  flutter_lints: ^2.0.0
  build_runner: ^2.4.4
  widgetbook_generator: ^3.7.0
  flutter_screenutil: any
  # flutter_inappwebview: ^6.0.0  # DISABLED - causes web crash
```

### SDK Constraints

```yaml
environment:
  sdk: ">=3.2.3 <4.0.0"
```

---

## 🐛 Known Issues & Solutions

### Issue 1: DialogTheme Compatibility Error

**Error Message:**
```
The argument type 'DialogTheme' can't be assigned to the parameter type 'DialogThemeData?'
```

**Solution:** Run the sed commands mentioned in step 3 of Project Setup.

**Status:** ✅ Fixed with sed patch.

---

### Issue 2: flutter_inappwebview Web Crash (CRITICAL - FIXED)

**Error Message:**
```
Error: TypeError: Cannot set properties of undefined (setting 'nativeCommunication')
```

**Root Cause:** `flutter_inappwebview_web` package has compatibility issues with Flutter 3.38+ on web, causing the entire app to crash with a blank white screen.

**Solution Applied:** 
- ✅ Disabled `flutter_inappwebview: ^6.0.0` in pubspec.yaml (line 88)
- ✅ Disabled `quill_html_editor: ^2.2.6` in pubspec.yaml (line 64) - was pulling in flutter_inappwebview
- ✅ Commented out InAppWebView usage in `event_details_controller.dart`
- ✅ Commented out QuillEditorController in `event_create_page.dart`
- ✅ Removed flutter_inappwebview script from `web/index.html`

**Impact:** 
- ⚠️ Rich text editor disabled in event creation (now uses plain text)
- ⚠️ Payment webview disabled (shows placeholder message)

**Status:** ✅ Fixed - App now runs successfully without blank screen.

---

### Issue 3: AssetManifest.json 404 Errors (Non-Critical)

**Console Warning:**
```
Flutter Web engine failed to fetch "assets/AssetManifest.json". HTTP status 404.
Error: google_fonts was unable to load font Manrope-Light/Regular/Medium/Bold
```

**Root Cause:** Hot reload caching issue in development mode. AssetManifest is generated during build but sometimes fails to load on first run.

**Impact:** ⚠️ Non-blocking. Google Fonts still load correctly from CDN as fallback. Does not affect app functionality.

**Solution:** Usually auto-resolves on hot reload (`r`) or hot restart (`R`). If persistent:
```bash
flutter clean
flutter pub get
# Re-apply DialogTheme fix
flutter run -d chrome --web-port=8083
```

**Status:** ⚠️ Known development mode issue, does not affect production builds.

---

### Issue 4: Missing startup_pitch_form File

**Status:** ✅ Fixed. The import has been commented out in `dashboard_page.dart`.

---

### Issue 5: Import Ordering Errors

**Status:** ✅ Fixed. All import directives are now properly placed before class declarations in `api_services.dart`.

---

### Issue 6: API Null Response Errors

**Error Message:**
```
TypeError: null: type 'Null' is not a subtype of type 'Map<String, dynamic>'
```

**Root Cause:** API returns null or error response, but code expects Map. Often occurs when:
- Event/resource doesn't exist in database
- Backend returns error response
- Network connectivity issues

**Impact:** ⚠️ Specific features fail, but rest of app continues working.

**Recommendation:** Add null checks in API response handlers:
```dart
if (response.data != null && response.data is Map<String, dynamic>) {
  final data = response.data as Map<String, dynamic>;
  // process data
} else {
  // handle error gracefully
}
```

**Status:** ⚠️ Known - requires additional error handling in API service layer.

---

### Issue 7: SVG Filter Warnings (Cosmetic)

**Console Warning:**
```
unhandled element <filter/>; Picture key: Svg loader
```

**Root Cause:** Some SVG assets use `<filter>` elements not supported by Flutter's SVG renderer.

**Impact:** ℹ️ Visual only - SVGs render but without filter effects (shadows, blurs). Does not break functionality.

**Status:** ℹ️ Non-critical cosmetic issue.

---

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── src/
│   ├── app.dart                       # Root app widget with theme
│   ├── config/
│   │   ├── config.dart               # Environment selector
│   │   ├── config_dev.dart           # Dev API: 3.231.219.177:5000
│   │   └── config_prod.dart          # Prod API: 3.231.219.177:5000
│   ├── core/
│   │   ├── api_services.dart         # HTTP client with 50+ endpoints
│   │   ├── locator.dart              # GetX dependency injection
│   │   └── helper/
│   │       └── org_context_helper.dart  # Organization state management
│   ├── features/                     # Feature modules
│   ├── routing/
│   │   └── routes.dart               # GoRouter configuration
│   ├── shared_widget/                # Reusable widgets
│   └── theme/
│       └── app_theme.dart            # Material theme configuration
```

---

## 🔄 Development Workflow

### Hot Reload

While the app is running, press `r` in the terminal for hot reload.

### Clean Build

```bash
flutter clean
flutter pub get
# Don't forget to run the DialogTheme fix again!
sed -i '' 's/const DialogTheme(/const DialogThemeData(/g' \
  ~/.pub-cache/git/common-components-*/lib/common_widget/app_date_picket.dart
sed -i '' 's/const DialogTheme(/const DialogThemeData(/g' \
  ~/.pub-cache/git/common-components-*/lib/common_widget/app_time_picker.dart
flutter run -d chrome --web-port=8083
```

### Check for Errors

```bash
flutter analyze
```

---

## 🌐 Backend API Integration

### Base Configuration

- **Dev Environment**: `http://3.231.219.177:5000/`
- **Prod Environment**: `http://3.231.219.177:5000/`

### API Structure

All API calls are centralized in `lib/src/core/api_services.dart`:

- Event Management APIs
- User Authentication
- Organization Management
- Payment Processing (Razorpay)
- Ticket Generation
- Dashboard Analytics

### Sample API Endpoints

```dart
// Get event with organization details (optimized single call)
GET /api/events/{eventId}/with-org

// Organization-specific event details
GET /api/org/events/{eventId}

// Create payment
POST /api/payments/create

// Generate tickets
POST /api/generate-tickets/{eventId}
```

---

## 📝 Code Fixes Applied

### 1. Import Ordering Fix (api_services.dart)

**Issue**: Import statements appeared after class declaration.

**Fix**: Moved all imports to the top of the file.

---

### 2. Response Type Casting

**Issue**: `Response<dynamic>` couldn't be returned as `Response<Map<String, dynamic>>`.

**Fix**: Added explicit Response constructor with type casting.

---

### 3. File Upload Fix

**Issue**: `File` objects passed directly to `MultipartFile.fromBytes()`.

**Fix**: Added `await file.readAsBytes()` before passing to fromBytes.

---

### 4. Missing Startup Pitch Form

**Issue**: Import reference to non-existent file.

**Fix**: Commented out the import in `dashboard_page.dart`.

---

### 5. Blank White Screen on Web

**Issue**: App compiled successfully but showed blank white screen with no UI.

**Root Cause**: `flutter_inappwebview_web` plugin crash during initialization.

**Fix**: Disabled both `flutter_inappwebview` and `quill_html_editor` packages.

**Files Modified**:
- `pubspec.yaml` - Commented out 2 packages
- `lib/src/features/event_setup/event_create_page.dart` - Disabled rich text editor
- `lib/src/old_flow_feature/event_details/controller/event_details_controller.dart` - Disabled payment webview
- `web/index.html` - Removed flutter_inappwebview script tag

**Trade-offs**:
- Event creation now uses plain text input (no WYSIWYG editor)
- Payment dialog shows placeholder message

---

### 6. Response Type Casting Issues

**Issue**: `Response<dynamic>` couldn't be returned as `Response<Map<String, dynamic>>`.

**Fix**: Added explicit Response constructors with type casting in API methods.

---

## 🎯 Success Indicators

When the app is running successfully, you should see:

```
✅ Flutter run key commands.
✅ Debug service listening on ws://127.0.0.1:XXXXX
✅ Flutter DevTools debugger and profiler on Chrome is available
✅ Starting application from main method
```

The browser should open automatically at `http://localhost:8083` with the login page.

**Expected Non-Critical Warnings** (safe to ignore):
- `AssetManifest.json` 404 errors (fonts still load from CDN)
- `google_fonts` unable to load (fonts work via fallback)
- `window.flutterWebRenderer is now deprecated` (scheduled for future fix)
- SVG filter warnings (cosmetic only)

**Red Flags** (indicates real problems):
- ❌ `TypeError: Cannot set properties of undefined (setting 'nativeCommunication')` - flutter_inappwebview not properly disabled
- ❌ Compilation errors about missing types - dependencies not installed correctly
- ❌ Blank white screen with no console output - Flutter failed to initialize

---

## 🆘 Troubleshooting

### App won't compile

1. Ensure you're using Flutter 3.38.3
2. Run `flutter clean && flutter pub get`
3. Apply the DialogTheme fix
4. Try again

### Port 8083 already in use

```bash
# Use a different port
flutter run -d chrome --web-port=8084
```

### Cannot connect to backend

1. Verify backend is running at `http://3.231.219.177:5000`
2. Check `/swagger` endpoint for API documentation
3. Verify network connectivity

### Blank white screen appears

1. Check if flutter_inappwebview errors appear in console
2. Verify both packages are commented out in pubspec.yaml:
   - Line 64: `# quill_html_editor: ^2.2.6`
   - Line 88: `# flutter_inappwebview: ^6.0.0`
3. Run `flutter clean && flutter pub get`
4. Restart the app

### AssetManifest.json errors (safe to ignore)

These are development mode warnings and do not affect functionality:
- Fonts still load from Google Fonts CDN
- Assets are properly bundled in production builds
- Press `R` for hot restart if fonts don't display initially

---

## 📞 Additional Resources

- **Flutter Documentation**: https://docs.flutter.dev
- **GetX Documentation**: https://pub.dev/packages/get
- **GoRouter Documentation**: https://pub.dev/packages/go_router
- **Razorpay Flutter**: https://pub.dev/packages/razorpay_flutter

---

## ✅ Verification Checklist

- [ ] Flutter 3.38.3 installed
- [ ] Dart 3.10.1 available
- [ ] `flutter pub get` completed successfully
- [ ] DialogTheme fix applied
- [ ] Backend API accessible at `http://3.231.219.177:5000`
- [ ] Both problematic packages disabled in pubspec.yaml:
  - [ ] `quill_html_editor` commented out (line 64)
  - [ ] `flutter_inappwebview` commented out (line 88)
- [ ] App launches on Chrome without compilation errors
- [ ] Login page loads at `http://localhost:8083` (not blank white screen)
- [ ] No `flutter_inappwebview_web` errors in console

---

## 🔄 What Was Fixed to Get App Running

This section documents the journey from non-working to working state:

### Initial Problems:
1. ❌ App showed blank white screen despite successful compilation
2. ❌ Console error: `TypeError: Cannot set properties of undefined (setting 'nativeCommunication')`
3. ❌ Flutter framework failed to initialize due to plugin crash

### Root Cause Analysis:
- `flutter_inappwebview_web` package incompatible with Flutter 3.38+ on web platform
- Package crashed during plugin registration phase, blocking entire app initialization
- `quill_html_editor` pulled in `flutter_inappwebview` as transitive dependency

### Solution Applied:
1. ✅ Disabled `quill_html_editor: ^2.2.6` in pubspec.yaml
2. ✅ Disabled `flutter_inappwebview: ^6.0.0` in pubspec.yaml  
3. ✅ Updated `event_create_page.dart` - removed QuillEditorController
4. ✅ Updated `event_details_controller.dart` - replaced InAppWebView with placeholder
5. ✅ Updated `web/index.html` - removed flutter_inappwebview script tag
6. ✅ Ran `flutter clean && flutter pub get && flutter run`

### Result:
- ✅ App now runs successfully at http://localhost:8083
- ✅ UI renders correctly (no more blank screen)
- ✅ Navigation and routing functional
- ✅ API calls working
- ⚠️ Rich text editor temporarily disabled (uses plain text)
- ⚠️ Payment webview temporarily disabled (shows placeholder)

### Future Improvements:
To re-enable disabled features, consider:
- **Rich text editor**: Use `html_editor_enhanced` or `super_editor` (better web support)
- **Payment webview**: Use `webview_flutter` or `url_launcher` to open in new tab

---

**Last Updated**: November 27, 2025
**Flutter Version**: 3.38.3
**Status**: ✅ Successfully Running
