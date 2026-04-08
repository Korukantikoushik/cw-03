
# Flutter Task Manager App

## Overview
This project is a Flutter task management app built with StatefulWidget and Firebase Firestore. It supports full CRUD operations on tasks and nested subtasks with real-time synchronization.

## Features
- Add new tasks
- View tasks in real time from Firestore
- Mark tasks as completed
- Delete tasks
- Add nested subtasks
- Delete subtasks
- Toggle subtask completion
- Loading, empty, and error states
- Input validation for empty tasks

## Enhanced Features
1. **Search / Filter**
   - Users can search tasks in real time by title.
   - This improves usability when the list becomes longer.

2. **Dark Mode**
   - The app uses `ThemeMode.system`.
   - This allows the app to automatically match the device theme.

## Technologies Used
- Flutter
- Firebase Core
- Cloud Firestore

## Project Structure
```text
lib/
  main.dart
  models/
    task.dart
  services/
    task_service.dart
  screens/
    task_list_screen.dart
  widgets/
    subtask_input_dialog.dart