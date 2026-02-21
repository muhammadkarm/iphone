# NotesApp - iOS Notes Application

A simple and elegant note-taking application for iPhone built with Swift and SwiftUI.

## Features

- ✅ Create, read, update, and delete notes
- ✅ Beautiful SwiftUI interface
- ✅ Local data persistence using UserDefaults
- ✅ Sort notes by modification date
- ✅ Clean MVVM architecture
- ✅ Fully responsive design for all iPhone models

## Requirements

- iOS 14.0 or later
- Xcode 13.0 or later
- Swift 5.5 or later
- macOS 11.0 or later (for development)

## Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/NotesApp.git
cd NotesApp
```

2. Open the project in Xcode:
```bash
open NotesApp/NotesApp.xcodeproj
```

3. Select your target device or simulator
4. Press Cmd+R to build and run

## Project Structure

```
NotesApp/
├── NotesApp/
│   ├── NotesAppApp.swift          # Main app entry point
│   ├── Models/
│   │   └── Note.swift             # Note data model
│   ├── ViewModels/
│   │   └── NotesViewModel.swift    # Business logic
│   └── Views/
│       ├── ContentView.swift       # Main notes list
│       ├── NoteDetailView.swift    # Note editing
│       └── AddNoteView.swift       # Create new notes
└── Info.plist                      # App configuration

```

## Architecture

This app follows the **MVVM (Model-View-ViewModel)** architecture pattern:

- **Models**: Define the data structure (Note)
- **ViewModels**: Handle business logic and state management (NotesViewModel)
- **Views**: UI components built with SwiftUI

## Data Persistence

Notes are automatically saved to the device using **UserDefaults**. When you create or modify a note, the data is persisted and will remain after app restarts.

## Usage

1. **Create a Note**: Tap the + button and enter your note title and content
2. **View a Note**: Tap any note in the list to see full details
3. **Edit a Note**: Open a note and modify the content, then tap "Done"
4. **Delete a Note**: Swipe left on a note and tap the delete button

## Development

### Building from Source

```bash
cd NotesApp
xcodebuild -scheme NotesApp -configuration Debug build
```

### Running Tests

Currently no automated tests. Feel free to contribute!

## Future Enhancements

- [ ] Cloud synchronization with iCloud
- [ ] Search functionality
- [ ] Rich text formatting (bold, italic, etc.)
- [ ] Categories/Tags for notes
- [ ] Dark mode support
- [ ] Export notes to PDF
- [ ] Biometric authentication

## Contributing

Pull requests are welcome! For major changes, please open an issue first to discuss what you would like to change.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Author

Created as a demonstration of iOS SwiftUI development best practices.

---

For support or questions, please open an issue on GitHub.
