# Flutter Provider Demo

This project demonstrates how to manage state in Flutter using the **Provider** package.

I created this project while studying Flutter on **Stepik** and practicing different Provider concepts.

## Features

### 1. ChangeNotifierProvider – Counter

- Displays a counter value.
- Increases and decreases the counter.
- Uses `notifyListeners()` to update the UI.
- Uses `context.watch()` and `Consumer`.

### 2. FutureProvider – Users

- Loads user data from a local JSON file (`assets/users.json`).
- Uses `FutureProvider` to provide asynchronous data.
- Displays a loading indicator while data is loading.
- Shows user information in a ListView.

### 3. StreamProvider – Events

- Generates a new event every 2 seconds.
- Uses `Stream.periodic()` to create a stream.
- Updates the UI automatically using `Consumer`.

## Technologies Used

- Flutter
- Dart
- Provider
- JSON
- Async / Await
- Future and Stream

## What I Learned

- How to manage application state with Provider.
- How `ChangeNotifier` works.
- How to handle asynchronous data with `FutureProvider`.
- How to work with real-time updates using `StreamProvider`.
- How to connect JSON data with Flutter.

## Learning Source

- Stepik – Flutter Course
- Practical exercises and additional practice with ChatGPT.

---

**Project Status:** Completed as a learning project.
