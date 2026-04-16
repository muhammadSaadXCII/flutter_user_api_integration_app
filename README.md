# UserHub

A modern Flutter application that integrates with a user API to display and search user profiles. Built with Material Design 3, this app provides a clean and intuitive interface for browsing user information fetched from a REST API.

## Features

- **User Listing**: Fetch and display a list of users from the API
- **Search Functionality**: Real-time search through users by name or other attributes
- **User Profiles**: Detailed view of individual user information including contact details, company, and location

## Screenshots

| Home Screen | User Profile Screen |
|---|---|
| ![Home Screen](assets/images/home_screen.png) | ![User Profile Screen](assets/images/user_profile_screen.png) |


## Getting Started

### Prerequisites

- Flutter SDK (^3.11.4)
- Dart SDK (included with Flutter)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/muhammadSaadXCII/flutter_user_api_integration_app.git
   cd flutter_user_api_integration_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## Dependencies

- **http**: For making HTTP requests to the API

## API Integration

This app integrates with [DummyJSON](https://dummyjson.com/) API for demonstration purposes. The API provides:

- User data with comprehensive information
- Search functionality
- RESTful endpoints


## Project Structure

```
lib/
├── main.dart              # App entry point and theme configuration
├── models/
│   └── user_model.dart    # User data model
├── screens/
│   ├── home_screen.dart   # Main screen with user list and search
│   └── user_profile_screen.dart  # Individual user profile view
└── services/
    └── api_service.dart   # API integration layer
```