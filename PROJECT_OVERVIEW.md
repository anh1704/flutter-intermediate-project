# Week 1 Flutter Projects - Overview

## 🎯 Project Summary

This project contains 5 intermediate Flutter applications demonstrating core concepts including UI design, state management, API integration, and responsive layouts.

---

## 📱 Projects

### 1. Personal Profile App ✨
**Features:**
- ✅ Responsive layout with Material 3 design
- ✅ Dark mode toggle (independent from main app theme)
- ✅ Hero animations for profile picture
- ✅ Interactive skill cards with grid layout
- ✅ Social media links section
- ✅ Contact information cards with icons
- ✅ Expandable app bar with gradient background
- ✅ About me section

**Technical Implementation:**
- `CircleAvatar` for profile picture
- `Card` widgets with custom styling
- `GridView.builder()` for skills display
- `StatefulWidget` for dark mode state
- Responsive layout using `MediaQuery`
- Custom gradient backgrounds

---

### 2. Todo App (Local State) ✅
**Features:**
- ✅ Add, edit, complete, and delete tasks
- ✅ Task statistics (Total, Completed, Pending)
- ✅ Swipe to delete with Dismissible
- ✅ Task completion checkbox
- ✅ Timestamps with relative time display
- ✅ Empty state illustration
- ✅ Modern Material 3 UI with cards
- ✅ Expandable app bar with gradient

**Technical Implementation:**
- `StatefulWidget` for local state management
- `setState()` for UI updates
- `ListView.builder()` for task list
- `Dismissible` widget for swipe actions
- Custom Task model class
- Animation controller for new tasks
- DateTime formatting utilities

---

### 3. News Reader App 📰
**Features:**
- ✅ Real-time news from NewsAPI.org
- ✅ Category filtering (7 categories)
- ✅ Beautiful news cards with images
- ✅ Error handling with retry button
- ✅ Loading indicators
- ✅ Article detail bottom sheet
- ✅ Hero animations for images
- ✅ Relative timestamp display
- ✅ Network image loading with placeholders

**Technical Implementation:**
- `http` package for API calls
- `FutureBuilder` for async data loading
- REST API integration
- Error handling and loading states
- `FilterChip` for categories
- `DraggableScrollableSheet` for article details
- Image caching and error handling
- JSON parsing

---

### 4. Chat UI Clone 💬
**Features:**
- ✅ WhatsApp/Messenger-style interface
- ✅ Message bubbles (sent/received)
- ✅ Timestamps with smart grouping
- ✅ Read receipts (single/double check)
- ✅ Online status indicator
- ✅ Attachment options (Gallery, Camera, Document, Location)
- ✅ Emoji button placeholder
- ✅ Auto-scroll to bottom on new message
- ✅ Responsive message width

**Technical Implementation:**
- `ListView.builder()` for messages
- Custom `ChatMessage` model
- `ScrollController` for auto-scrolling
- Dynamic bubble colors and alignment
- `ModalBottomSheet` for attachments
- Timestamp formatting and grouping
- Material Design 3 styling

---

### 5. Note App (Provider State) 📝
**Features:**
- ✅ Create, edit, and delete notes
- ✅ Color picker for notes (8 colors)
- ✅ Grid layout for note cards
- ✅ Real-time updates with Provider
- ✅ Note preview in cards
- ✅ Confirmation dialog for deletion
- ✅ Empty state illustration
- ✅ Popup menu for note actions
- ✅ Timestamp display

**Technical Implementation:**
- `Provider` package for state management
- `ChangeNotifier` pattern
- Custom `Note` model with properties
- `GridView` with responsive layout
- `Consumer` widget for reactive UI
- `PopupMenuButton` for actions
- Color customization per note
- Dialog-based note editing

---

## 🎨 UI/UX Features

### Common Features Across All Apps:
- ✅ Material 3 Design System
- ✅ Custom color schemes
- ✅ Gradient backgrounds in app bars
- ✅ `SliverAppBar.large()` for modern headers
- ✅ Card-based layouts
- ✅ Smooth animations
- ✅ Responsive design
- ✅ Empty state handling
- ✅ Icon-based navigation
- ✅ Custom color indicators

---

## 🛠 Technical Stack

**Dependencies:**
- `flutter`: Flutter SDK
- `http: ^0.13.6`: HTTP requests for News API
- `provider: ^6.0.5`: State management for Notes app
- `cupertino_icons`: iOS-style icons

**Key Flutter Widgets Used:**
- `SliverAppBar` & `CustomScrollView`
- `Card`, `ListTile`, `CircleAvatar`
- `GridView`, `ListView.builder()`
- `FutureBuilder`, `Consumer`
- `TextField`, `FloatingActionButton`
- `Dismissible`, `FilterChip`
- `Hero`, `InkWell`
- `ModalBottomSheet`, `AlertDialog`

---

## 🚀 How to Run

1. **Ensure Flutter is installed:**
   ```bash
   flutter doctor
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

4. **Select a device:**
   - iOS Simulator
   - Android Emulator
   - Physical Device
   - Chrome (Web)

---

## 📚 Learning Outcomes

### Core Concepts Covered:
1. **Layout & UI:**
   - Column, Row, Container
   - Responsive layouts
   - Material Design 3
   - Custom themes
   - Gradient backgrounds

2. **State Management:**
   - StatefulWidget & setState()
   - Provider pattern
   - ChangeNotifier
   - Consumer widget

3. **Navigation:**
   - Navigator.push()
   - MaterialPageRoute
   - Modal bottom sheets
   - Dialogs

4. **API Integration:**
   - HTTP requests
   - JSON parsing
   - FutureBuilder
   - Error handling
   - Loading states

5. **Animations:**
   - Hero animations
   - AnimationController
   - Smooth transitions

6. **Advanced Widgets:**
   - CustomScrollView
   - SliverAppBar
   - Dismissible
   - FilterChip
   - GridView

---

## 🎓 Project Structure

```
lib/
├── main.dart                 # App entry point & project list
├── 1_personal_profile/
│   └── profile_screen.dart   # Profile app
├── 2_todo_app/
│   └── todo_screen.dart      # Todo app
├── 3_news_reader/
│   └── news_screen.dart      # News reader
├── 4_chat_ui/
│   └── chat_screen.dart      # Chat UI
└── 5_note_app/
    ├── notes_screen.dart     # Notes UI
    └── note_provider.dart    # State management
```

---

## 🎨 Design Highlights

Each app has its own color theme:
- 🔵 **Profile**: Blue gradient
- 🟢 **Todo**: Green gradient  
- 🟠 **News**: Orange gradient
- 🟣 **Chat**: Purple accents
- 🔷 **Notes**: Teal gradient + custom note colors

---

## 📝 Notes

- The News Reader requires an active internet connection
- API key for NewsAPI.org is already included
- Dark mode in Profile app is independent from system theme
- All apps use Material 3 design system
- Provider state is shared across the Notes app

---

## 🌟 Future Enhancements

Potential improvements:
- [ ] Add local storage (SharedPreferences, Hive)
- [ ] Implement search functionality
- [ ] Add more animations
- [ ] Theme persistence
- [ ] Internationalization (i18n)
- [ ] Unit tests
- [ ] Integration tests

---

**Developed for Flutter Intermediate Learning - Week 1** 🚀
