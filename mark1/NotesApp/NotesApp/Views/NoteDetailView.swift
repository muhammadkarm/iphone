import SwiftUI

struct NoteDetailView: View {
    @EnvironmentObject var viewModel: NotesViewModel
    @State var note: Note
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Title")) {
                    TextField("Note Title", text: $note.title)
                }
                
                Section(header: Text("Content")) {
                    TextEditor(text: $note.content)
                        .frame(minHeight: 200)
                }
                
                Section(header: Text("Date")) {
                    Text("Created: \(note.createdDate.formatted(date: .abbreviated, time: .shortened))")
                    Text("Modified: \(note.modifiedDate.formatted(date: .abbreviated, time: .shortened))")
                }
            }
            .navigationTitle("Edit Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        note.modifiedDate = Date()
                        viewModel.updateNote(note)
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    NoteDetailView(note: Note(title: "Sample", content: "This is a sample note"))
        .environmentObject(NotesViewModel())
}
