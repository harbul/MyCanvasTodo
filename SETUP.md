# Xcode Project Setup

This project uses Swift Package Manager structure, but for a full iOS app with Keychain, BackgroundTasks, and UserNotifications, you need an Xcode project.

## Option 1: Create Xcode Project Manually (Recommended)

1. Open Xcode
2. File → New → Project
3. Choose **iOS** → **App**
4. Product Name: `CanvasTodo`
5. Interface: **SwiftUI**
6. Language: **Swift**
7. Storage: **SwiftData** (we'll use this later)
8. Uncheck "Include Tests" (we already have tests)
9. Save in the project root directory

10. **Add existing source files:**
    - Right-click the project → Add Files to "CanvasTodo"
    - Select `Sources/CanvasTodo` folder
    - Make sure "Create groups" is selected
    - Click "Add"

11. **Add existing test files:**
    - Right-click the project → Add Files to "CanvasTodo"
    - Select `Tests/CanvasTodoTests` folder
    - Make sure "Create groups" is selected
    - Click "Add"

12. **Configure Info.plist:**
    - Copy `Info.plist` to the project root
    - In Xcode project settings → Info tab, set "Custom iOS Target Properties" to use `Info.plist`

13. **Set deployment target:**
    - Project settings → General → Deployment Info → iOS 17.0

14. **Enable capabilities:**
    - Signing & Capabilities → Add:
      - Background Modes (Background fetch, Remote notifications)
      - Keychain Sharing (optional, for development)

## Option 2: Use xcodegen (If Installed)

If you have `xcodegen` installed:

```bash
brew install xcodegen
xcodegen generate
open CanvasTodo.xcodeproj
```

## After Setup

1. Select your development team in Signing & Capabilities
2. Connect your iPhone or select a simulator
3. Press Run (▶️)

The app will show the onboarding screen if no credentials are saved, or the main app if authenticated.
