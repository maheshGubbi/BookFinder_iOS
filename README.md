# BookFinder iOS App

An iOS application for searching and saving books using the Open Library API, built with SwiftUI and following Clean Architecture principles.

## 📱 Features

- Search books by title using the Open Library API
- View book details with cover image and description
- Save favorite books locally
- Pull-to-refresh functionality
- Pagination for infinite scrolling
- Shimmer loading animations
- Animated book cover rotation on detail screen

## 🏗 Architecture

This app follows the Clean Architecture pattern with MVVM:

- Models
- Views
- ViewModels
- Repositories
- Services
- Utils

### Layers

1. **Models**: Data structures representing books and responses
2. **Views**: SwiftUI views for UI presentation
3. **ViewModels**: Business logic and state management
4. **Repositories**: Data access layer abstraction
5. **Services**: Network and local storage implementations

## 🛠 Technical Stack

- **Language**: Swift
- **UI Framework**: SwiftUI
- **Architecture**: MVVM with Clean Architecture
- **Networking**: URLSession with Combine
- **Local Storage**: UserDefaults (for simplicity, could be extended to Core Data)
- **Images**: AsyncImage
- **State Management**: ObservableObject/@Published
- **Dependency Injection**: Manual

## 📡 API Integration

The app integrates with the Open Library API:

1. **Search API**: `https://openlibrary.org/search.json?title={query}&limit=20&page={page}`
2. **Book Details API**: `https://openlibrary.org/works/{work_id}.json`
3. **Cover Images**: `https://covers.openlibrary.org/b/id/{cover_id}-M.jpg`

## 🗄 Database Design

Books are stored locally using UserDefaults with the following structure:

```swift
struct SavedBook: Identifiable {
    let id: String           // Work ID from Open Library
    let title: String        // Book title
    let author: String       // Author name
    let coverURL: String?    // Cover image URL
    let publishYear: Int?    // First publish year
    let description: String? // Book description
    let isSaved: Bool        // Save status
    let createdAt: Date      // When the book was saved
}
```

## 🚀 Setup Instructions

1. Clone the repository
2. Open `BookFinder.xcodeproj` in Xcode
3. Build and run the project

### Command Line Build Options

For building from the command line, two scripts are provided:

1. **[build_simulator.sh](file:///Users/maheshgubbi/Documents/Trials/BookFinder/build_simulator.sh)** - Builds the app for iOS Simulator
2. **[build_and_run.sh](file:///Users/maheshgubbi/Documents/Trials/BookFinder/build_and_run.sh)** - Builds and runs the app in iOS Simulator

To use these scripts:
```bash
# Make the script executable
chmod +x build_simulator.sh

# Run the script
./build_simulator.sh
```

## 🧪 Testing

The app includes unit tests for:

- Network service functionality
- Repository operations
- View model logic

To run tests:
1. Select the test target in Xcode
2. Press `Cmd + U` or click the test button

## 📝 Known Limitations

- Local storage uses UserDefaults for simplicity (could be upgraded to Core Data for production)
- No offline functionality for search results
- Limited error handling for network failures
- Basic UI without extensive customization

## 🔄 Cross-Platform Discussion

While this implementation is iOS-specific, the architecture allows for cross-platform adaptation:

- **Shared**: Models, business logic in ViewModels, and Repositories could be shared
- **Platform-specific**: Views and Services would need to be reimplemented for other platforms
- **Networking**: Could use platform-specific networking libraries or cross-platform solutions like Alamofire
- **Storage**: Local storage implementation would vary by platform