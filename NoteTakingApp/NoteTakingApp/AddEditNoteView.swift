//
//  AddEditNoteView.swift
//  NoteTakingApp
//
//  Created by Regie Lopez on 2/13/26.
//

import SwiftUI

struct AddEditNoteView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: NotesViewModel
    
    // If this is nil, we are adding a new note. If it has a value, we are editing.
    var noteToEdit: Note?
    
    @State private var title: String = ""
    @State private var content: String = ""
    
    var body: some View {
        Form {
            Section(header: Text("Note Details")) {
                TextField("Enter Title", text: $title)
                    .font(.headline) // Customization 1: Font styling
                
                // TextEditor for multi-line content
                TextEditor(text: $content)
                    .frame(height: 200)
            }
        }
        .navigationTitle(noteToEdit == nil ? "Add Note" : "Edit Note")
        .toolbar {
            Button("Save") {
                if let note = noteToEdit {
                    viewModel.updateNote(note: note, newTitle: title, newContent: content)
                } else {
                    viewModel.addNote(title: title, content: content)
                }
                dismiss()
            }
            .disabled(title.isEmpty) // Prevent saving empty notes
        }
        .onAppear {
            // Pre-fill fields if we are editing
            if let note = noteToEdit {
                title = note.title
                content = note.content
            }
        }
    }
}
