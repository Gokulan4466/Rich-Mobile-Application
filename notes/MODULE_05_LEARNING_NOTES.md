# Module 05 — Advanced Mobile Development: Learning Notes

## 1. Advanced State Management
State is information that changes while an app is running, such as cart quantities, selected filters, or a signed-in user.

### Provider and ChangeNotifier
- `ChangeNotifier` stores state and calls `notifyListeners()` when data changes.
- `ChangeNotifierProvider` makes the state object available to widgets.
- `context.read<T>()` accesses a provider without subscribing to rebuilds.
- `Consumer<T>` rebuilds the UI when provider state changes.

In this project, `CartProvider` holds selected food items and quantities. It calculates the item count and total, then notifies the UI after add/remove/clear actions.

## 2. Local Notifications
A local notification is created by the app and displayed by the operating system. It can inform users about a reminder, update, or local event without a remote push server.

Typical steps:
1. Add the notifications package.
2. Initialize the notification plugin.
3. Define an Android notification channel and display settings.
4. Request notification permission where the OS requires it.
5. Schedule or display the notification.

The app includes a notification demo. For production, implement explicit runtime notification permission requests and verify behavior across Android/iOS versions.

## 3. Device Permissions
Sensitive hardware and data APIs require user consent. Request permission when the user starts a feature, explain why it is needed, and handle denied or permanently denied results gracefully.

Common permissions:
- Location: GPS / device location
- Camera: capture a new photo
- Photos/gallery: choose an existing image
- Notifications: show app notifications

Never assume a permission is granted. Avoid repeatedly prompting after permanent denial; direct the user to app settings where appropriate.

## 4. Location Coordinates
The `geolocator` package checks whether location services are enabled, requests permission, and obtains a `Position` containing latitude and longitude.

A location is sensitive personal data. Collect it only when necessary, explain its purpose, and do not upload or store it without clear consent.

## 5. Camera and Gallery
`image_picker` launches the system camera or gallery chooser. The returned `XFile` can be used to display, resize, or upload an image. This demo reports the selected file name and keeps the image local.

## 6. Feature-Rich App Flow
The sample is a food ordering prototype:
- Browse menu items
- Search and filter by category
- Add food to cart
- Increase/decrease quantities or remove an item
- Review total and place a demo order
- Try location, camera/gallery, and notification features

Checkout is only a local demonstration; it does not take payment or submit an order to a backend.

## 7. Error Handling
Use `try/catch` around asynchronous device and network calls. Show user-friendly messages, avoid exposing stack traces, check `context.mounted` before using a context after an `await`, and provide retry or fallback behavior when useful.

## 8. Performance Profiling
Use Flutter's profile build for realistic performance analysis:
```bash
flutter run --profile
```
Flutter DevTools helps inspect:
- Frame rendering and jank
- CPU usage
- Memory allocation and leaks
- Widget rebuilds
- Network and timeline events

Performance practices:
- Use `const` widgets where possible
- Keep state local when global state is unnecessary
- Use `ListView.builder` for large lists
- Avoid expensive work in `build()`
- Resize/compress images
- Dispose controllers and subscriptions
- Measure before optimizing

## 9. Build Configurations
Debug builds support development and debugging. Profile builds are optimized for performance measurement. Release builds are optimized for distribution.

Android examples:
```bash
flutter run
flutter run --profile
flutter build apk --release
flutter build appbundle --release
```
For production, configure signing keys securely and never commit keystore passwords or private credentials.

## 10. Android and iOS Permissions
Use the example configuration files in `platform_config/` as guidance. After creating native platform folders with `flutter create .`, add only the permissions needed by the app. Permission declarations and runtime permission behavior depend on platform and OS version.

## Viva / Exam Questions
1. What is state management and why is it needed?
2. Explain Provider and ChangeNotifier.
3. What is a local notification?
4. Why must apps request runtime permissions?
5. How do latitude and longitude represent a location?
6. Differentiate camera capture and gallery selection.
7. What is error handling in asynchronous Dart?
8. Explain Debug, Profile, and Release builds.
9. What is Flutter DevTools used for?
10. List ways to improve Flutter app performance.
