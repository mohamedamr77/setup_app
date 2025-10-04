
# localization

# Generate localization files
flutter pub run easy_localization:generate -S assets/translations -O lib/core/utils/generated

# Generate localization keys (for strongly typed access)
flutter pub run easy_localization:generate -S assets/translations -O lib/core/utils/generated -f keys -o locale_keys.g.dart


# injectable

# Watch mode (auto-generates on changes)
flutter packages pub run build_runner watch

# One-time build
flutter packages pub run build_runner build


# device Preview

# Main entry point of the app with DevicePreview enabled in non-release modes
runApp(
DevicePreview(
enabled: !kReleaseMode,
builder: (context) => MyApp(), // Wrap your app
),
);

# in material app:
useInheritedMediaQuery: true,
locale: DevicePreview.locale(context),
builder: DevicePreview.appBuilder,
