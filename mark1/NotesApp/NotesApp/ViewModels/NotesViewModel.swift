import Foundation

class NotesViewModel: ObservableObject {
    @Published var notes: [Note] = []
    
    private let saveKey = "notes"
    
    init() {
        loadNotes()
    }
    
    func addNote(_ note: Note) {
        notes.append(note)
        saveNotes()
    }
    
    func updateNote(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index] = note
            saveNotes()
        }
    }
    
    func deleteNote(_ note: Note) {
        notes.removeAll { $0.id == note.id }
        saveNotes()
    }
    
    private func saveNotes() {
        if let encoded = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    private func loadNotes() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Note].self, from: data) {
            notes = decoded
        } else {
            // Load sample notes if no data exists
            notes = [
                Note(title: "Welcome to Notes", content: "Create your first note by tapping the + button!", createdDate: Date(), modifiedDate: Date()),
                Note(title: "Sample Note", content: "This is a sample note to show you how it works.", createdDate: Date().addingTimeInterval(-3600), modifiedDate: Date().addingTimeInterval(-3600))
            ]
            saveNotes()
        }
    }
}
