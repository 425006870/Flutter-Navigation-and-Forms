# Week 15: Flutter Navigation and Forms

A Flutter application demonstrating named navigation, form validation, and data passing between screens.

## Overview

This application collects user registration information (Full Name and Email Address), validates the input, and opens a confirmation screen only when all validation rules pass.

## Features

- **Two-Screen Flow**: Form Screen (`/`) → Confirmation Screen (`/confirmation`) → Back (`Navigator.pop()`)
- **Named Routes**: Configured in `MaterialApp` using `initialRoute` and `routes`
- **Form Validation**: Uses `GlobalKey<FormState>` and `TextFormField` with specific error messages
- **Data Passing**: Passes typed `_FormPayload` objects as route arguments
- **State Preservation**: Form data is preserved when returning via the Back button

## Project Structure

```
week15_navigation_forms/
├── lib/
│   └── main.dart          # Main application code & screens
├── test/
│   └── widget_test.dart   # Automated widget tests
├── pubspec.yaml           # Project dependencies
└── README.md              # Documentation
```

## Running the App

```bash
flutter pub get
flutter run -d chrome
```

## Testing & Quality

```bash
# Format code
dart format .

# Analyze for issues
flutter analyze

# Run tests
flutter test
```

## Submission Checklist

1. **Flutter Source**: GitHub repository link
2. **Route Map**: Diagram showing `/` and `/confirmation` flow
3. **Form Screenshot**: Form with both input fields
4. **Validation Screenshot**: Error messages for empty/invalid fields
5. **Confirmation Screenshot**: Submitted name and email on confirmation screen
