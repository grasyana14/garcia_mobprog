# garcia_mobprog
Lab Activity 3A: Layout Widgets

### Integrating Widgets Across Screens
Reusable custom widgets were integrated across `HomeScreen`, `NewsfeedScreen`, `NotificationScreen`, and `ProfileScreen` to keep the UI consistent:
- **Navigation & Profile Tabs:** `HomeScreen` manages bottom navigation and dynamic AppBar titles, while `ProfileScreen` uses `DefaultTabController`, `TabBar`, and `TabBarView` to switch between **Posts**, **About**, and **Photos** beneath a `Stack` profile header.
- **Reused Components & Responsive Layout:** `NewsfeedCard` and `PostCard` were reused for feed and profile posts, `CustomInfo` structured the **About** tab, and `GridView` built the **Photos** gallery—all styled consistently with `flutter_screenutil` and shared theme constants.

### Challenges Encountered and How They Were Addressed
- **Asset Bundling (`404` Errors):** Fixed YAML indentation in `pubspec.yaml`, verified image filenames, and ran `flutter pub get` followed by a full `flutter run -d chrome` restart so Flutter Web bundled new local assets.
- **Dynamic Images & Fallbacks:** Added helper logic to resolve local `AssetImage` paths, `http`/`https` `NetworkImage` URLs, and default `Icon` fallbacks with `errorBuilder` handlers when values are empty or broken.
- **Layout Overflows & Nested Scrolling:** Used `Expanded` on flexible rows, `shrinkWrap: true` with `NeverScrollableScrollPhysics()` on `GridView`, and proper `TabBarView` sizing to eliminate `RenderFlex` overflows.
