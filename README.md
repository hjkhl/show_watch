# 📽️ WatchMate – Flutter Movie & Show Tracker (MVP)

A clean, modern Flutter application that lets users discover, track, review, and rate movies or shows.  
This MVP also includes a genre–based suggestion system to help users find what to watch next.

---

## 🚀 Overview

**WatchMate** is a Flutter-based app where users can:

- Browse popular movies/shows
- Add items to a personal **Watchlist**
- Track statuses:
    - **Watched**
    - **Watching**
    - **Want to Watch**
- Leave personal **ratings** and **reviews**
- Select genres and get **AI-like show suggestions**
- View everything in a clean, simple UI
- Built using **clean architecture principles**
- Uses **setState()** for state updates

> ⚡ This project is intentionally lightweight to serve as a starting MVP for a production-grade media tracking app.

---

## 📱 Features

### 🎬 1. Content Browsing
Users can explore a curated set of pre-loaded shows.

### 📝 2. Detailed Show Page
Each show displays:
- Genre
- Watch status
- Rating slider (0–5)
- Personal review
- Add to Watchlist button

### ⭐ 3. Watchlist
Dedicated screen showing:
- All saved shows
- Their watch status
- Their rating

### 🎯 4. Genre-Based Suggestions
Users can select genres and instantly see recommended shows based on the genres they like.

### 🧼 5. Clean UI and Architecture
- Minimal design
- Clear structure
- Simple navigation
- Material 3 (Material You) design

---

## 🗂️ Project Structure

lib/
┣ core/
│ ┗ app_data.dart
┣ features/
│ ┣ models/
│ │ ┗ show_model.dart
│ ┣ suggestion/
│ │ ┗ suggestion_service.dart
│ ┣ watchlist/
│ │ ┗ watchlist_service.dart
│ ┗ ui/
│ ┣ screens/
│ │ ┣ home_screen.dart
│ │ ┣ genre_suggestion_screen.dart
│ │ ┣ show_detail_screen.dart
│ │ ┗ watchlist_screen.dart
│ ┗ widgets/
│ ┗ show_card.dart
┗ main.dart


This structure follows clean architecture principles while keeping the project beginner-friendly.

---

## 🧩 Architecture Explanation

### ▶ Clean Architecture (Simplified)

| Layer | Description |
|-------|-------------|
| **core/** | Global services and app-level logic |
| **models/** | Data structures for shows and reviews |
| **suggestion/** | Business logic for generating recommendations |
| **watchlist/** | Logic for saving/managing watchlist |
| **ui/screens/** | Individual UI screens |
| **ui/widgets/** | Reusable components |

### Why setState()?
- Lightweight
- Easy to understand
- Perfect for MVP scale
- No need for Provider/Bloc/GetX yet

---

## 🛠️ Tech Stack

| Component | Technology |
|----------|------------|
| Framework | Flutter (3.35+) |
| Language | Dart |
| Architecture | Clean Architecture |
| State Management | setState() |
| UI | Material Design 3 |

---

## 🏃‍♂️ How to Run the App

### 1️⃣ Install Flutter
https://docs.flutter.dev/get-started/install

### 2️⃣ Clone the Repository
```sh
git clone https://github.com/yourusername/watchmate.git
cd watchmate

📌 Key Files Explained
#main.dart
Initializes services
Controls app theme
Loads the root widget

#app_data.dart
Central service locator
Stores SuggestionService and WatchlistService instances

#show_model.dart
Holds show information:
title
genre
image path
watch status
rating
review

#UI Screens

Screen	                        Description
home_screen.dart  	            Main page showing all movies/shows
genre_suggestion_screen.dart	Select genres and get suggested shows
show_detail_screen.dart     	Show details, rating, review, watchlist controls
watchlist_screen.dart	        Displays user’s saved movies/shows


#Widgets

Widget	        Purpose
show_card.dart	Reusable card for displaying show items

🧪 Future Enhancements
You can expand the MVP by adding:

⭐ Persistence
Hive local storage
SharedPreferences
Drift database

⭐ Backend Support
Firebase Auth
Cloud Firestore watchlist sync
TMDB API integration for real data

⭐ Smarter Recommendations
ML-based personalized suggestions
Viewing history–based rankings

⭐ UI Upgrades
Animations & transitions
Dark mode
Custom cards

👨‍💻 Contributing
Feel free to open issues, submit pull requests, or suggest new features.

📝 License
This project is released under the MIT License.