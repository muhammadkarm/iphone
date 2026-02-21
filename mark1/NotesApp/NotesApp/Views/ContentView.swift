import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: NotesViewModel
    @State private var showingAddNote = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.notes.sorted { $0.modifiedDate > $1.modifiedDate }) { note in
                    NavigationLink(destination: NoteDetailView(note: note)) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(note.title.isEmpty ? "Untitled" : note.title)
                                .font(.headline)
                            Text(note.content)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .lineLimit(2)
                            Text(note.modifiedDate, style: .date)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .onDelete { indices in
                    indices.forEach { index in
                        let sortedNotes = viewModel.notes.sorted { $0.modifiedDate > $1.modifiedDate }
                        viewModel.deleteNote(sortedNotes[index])
                    }
                }
            }
            .navigationTitle("Notes")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { showingAddNote = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddNote) {
                AddNoteView()
                    .environmentObject(viewModel)
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(NotesViewModel())
}
