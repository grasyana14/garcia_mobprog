# garcia_mobprog
Lab Activity 4A: Interactive Widgets

**Fishbowk** is a Flutter social mobile application built with `flutter_screenutil` for responsive UI scaling. This laboratory activity implements interactive post navigation, notification avatar rendering with fallbacks, and live like-count updates on the post detail screen.

---

## Implemented Enhancements

1. **Enhancement 1 — Clickable `PostCard` (`lib/widgets/post_card.dart` & `lib/screens/newsfeed_screen.dart`)**
   * Wrapped `PostCard` in an `InkWell` so tapping any post on the Newsfeed or Profile **Posts** tab navigates to `DetailScreen`.
   * Passes `userName`, `postContent`, `date`, `numOfLikes`, `imageUrl`, and `profileImageUrl` cleanly to `DetailScreen`.
2. **Enhancement 2 — Notification Avatar & Fallback (`lib/widgets/custom_info.dart` & `lib/screens/notification_screen.dart`)**
   * Updated `CustomInfo` to display a circular profile image (`CircleAvatar`) for both local assets and network URLs.
   * Falls back automatically to `Icons.person` when no image path is provided or when an image fails to load.
3. **Enhancement 3 — Live Like Increment on `DetailScreen` (`lib/screens/detail_screen.dart`)**
   * Converted `DetailScreen` into a `StatefulWidget` so clicking the **Like** button increments the displayed like count (`_likes++`) in real time.
4. **Responsive Layout & Overflow Fixes**
   * Standardized `ScreenUtilInit` (`412 × 715` design size) and wrapped action/stat rows in `Flexible`, `Expanded`, and `FittedBox` to eliminate `RenderFlex` overflow alerts across screen sizes.
