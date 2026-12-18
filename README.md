# Module 05 — Advanced Mobile Development
## Flutter Food Ordering Demo

A feature-rich Flutter learning project demonstrating advanced state management, local notifications, runtime permission handling, device APIs (location, camera/gallery), food ordering/cart flow, error handling, and build/profile guidance.

## Features
- Food menu with categories and search
- Cart state managed with Provider
- Quantity controls, subtotal, checkout demo
- Local notification demo
- Location permission + current coordinates (when supported and permission granted)
- Camera/gallery image picker demo (profile/avatar image)
- Loading/error/empty states and form validation
- Android/iOS permission configuration guidance
- Performance profiling, build variants, and error handling notes

## Requirements
- Flutter SDK (stable)
- Android Studio / VS Code
- Android emulator or physical Android device
- For iOS features: macOS with Xcode

## Run
```bash
flutter pub get
flutter run
```

## Device features setup
### Android
Review `android/app/src/main/AndroidManifest.xml.example` and add the relevant permissions to your actual generated Android manifest. Flutter project platform folders are created with:
```bash
flutter create .
```
Then configure permissions and run on a real device. Location and notifications can behave differently on emulator / OS versions.

### iOS
Review `ios/Runner/Info.plist.example` and add permission usage descriptions to the actual `ios/Runner/Info.plist`.

## Build
```bash
flutter build apk --release
flutter build appbundle --release
```

## Profile performance
```bash
flutter run --profile
```
Open Flutter DevTools from the IDE or run `dart devtools`. Use the Performance view, CPU profiler, memory view, and frame chart to identify expensive rebuilds, slow work, and memory issues.

## Error handling
- UI validates user input before checkout.
- Permission and device API failures are surfaced through snackbars.
- API/device actions use try/catch and mounted checks.
- For production, add crash reporting (e.g. Firebase Crashlytics), logging, retry policies, and tests.

## Demo limitations
- Checkout is local demo only; no payment or server order processing.
- Notification behavior may require notification permission on newer Android versions.
- Firebase/cloud services are not required for this module.

## Suggested screenshots
Save actual screenshots in `screenshots/`: menu, category filter, cart, checkout confirmation, location permission result, image picker result, and notification demo.

## GitHub
```bash
git add .
git commit -m "Add Module 05 advanced Flutter mobile app"
git push
```
