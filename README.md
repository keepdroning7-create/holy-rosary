# Holy Rosary

A simple, reverent Catholic Rosary prayer app for Android. All four sets of mysteries (Joyful, Sorrowful, Glorious, Luminous), full English prayers, bead-by-bead guidance, and a scripture passage from the **Douay-Rheims Bible** (public domain) for each of the twenty mysteries.

## Install on your phone

Grab the latest APK from [Releases](../../releases/latest):

- `app-release.apk` - universal (works on any Android phone)
- `app-arm64-v8a-release.apk` - smaller, for most modern phones (2017+)

Open the file on your phone; Android will prompt you to install. You may need to allow installs from your browser/file manager in Settings.

## Build locally

```bash
flutter pub get
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`.

## Scripture

Passages are from the Douay-Rheims Bible (Challoner revision, 1752), sourced from [Project Gutenberg #1581](https://www.gutenberg.org/ebooks/1581). Public domain, Catholic-approved.
