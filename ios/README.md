# NOVA MUSIC — Native iOS

This folder contains the native SwiftUI iOS application. The existing Android project is left unchanged.

## Build locally

1. Install Xcode and XcodeGen.
2. From this folder run:
   `brew install xcodegen`
   `xcodegen generate`
   `open NOVAMusic.xcodeproj`
3. Select an iPhone simulator or a connected iPhone and build.

## Current starter features

- Native SwiftUI player interface.
- Import one audio file from the Files app.
- Play, pause, seek, and skip 15 seconds.
- Dark NOVA visual theme.

## Creating an installable IPA

An IPA for a physical iPhone must be archived and signed with a valid Apple development/distribution certificate and provisioning profile. Configure signing in Xcode or add the required signing credentials to a protected CI environment. The GitHub Actions workflow currently builds an unsigned iOS Simulator app for validation; it does not produce a device-installable IPA.

The app is an initial playable prototype. Playlist management, background playback, lock-screen controls, artwork, and library scanning are future implementation steps.
