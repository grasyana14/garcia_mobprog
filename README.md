# garcia_mobprog
Lab Activity 2A: List Widgets

### Managing Posts and Notifications Efficiently
- **Reusable Widgets:** Used `NewsfeedCard` and `NotificationWidget` to avoid repeating UI code, passing dynamic parameters (`userName`, `date`, `numOfLikes`, `hasImage`, `name`, `post`, and `description`) for each item.
- **Scrollable Lists & Dynamic Navigation:** Rendered posts using `ListView` and notifications via `ListView.builder` with a `NotificationItem` model, while `HomeScreen` tracks `_selectedIndex` to update both the active screen and `AppBar` title dynamically.

### Challenges and Solutions
- **Invisible Bottom Navigation Icons:** Adding a 4th `BottomNavigationBarItem` caused unselected icons to blend into the light background. Fixed by setting `type: BottomNavigationBarType.fixed` and defining `selectedItemColor` and `unselectedItemColor`.
- **Right-Edge Text Overflow:** Long notification texts overflowed horizontally inside `NotificationWidget`. Resolved by wrapping the text `Column` in `Expanded` so strings wrap cleanly.
- **Unsaved State / Build Errors:** Unsaved edits across files caused entry-point errors and outdated previews. Resolved by saving all files (`Ctrl + K S`) and running a hot restart (`R`).
