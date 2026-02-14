//
//  NotesViewModel.swift
//  NoteTakingApp
//
//  Created by Regie Lopez on 2/13/26.
//

import Foundation
import SwiftUI
import Combine

class NotesViewModel: ObservableObject {
    // The main list of notes linked to the UI
    @Published var notes: [Note] = [] {
        didSet {
            saveNotes() // Auto-save whenever the list changes
        }
    }
    
    // Key for saving to storage
    let notesKey = "notes_list_data"
    
    init() {
        loadNotes()
    }
    
    // Requirement: Add New Note
    func addNote(title: String, content: String) {
        let newNote = Note(title: title, content: content)
        notes.append(newNote)
    }
    
    // Requirement: Update Existing Note
    func updateNote(note: Note, newTitle: String, newContent: String) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].title = newTitle
            notes[index].content = newContent
        }
    }
    
    // Requirement: Toggle Completion
    func toggleCompletion(note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].isCompleted.toggle()
        }
    }
    
    // Requirement: Delete Notes
    func deleteNote(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
    }
    
    // Requirement: Save to Persistent Storage (JSON Encoding)
    func saveNotes() {
        if let encoded = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(encoded, forKey: notesKey)
        }
    }
    
    // Requirement: Load from Persistent Storage
    func loadNotes() {
        if let data = UserDefaults.standard.data(forKey: notesKey) {
            if let decoded = try? JSONDecoder().decode([Note].self, from: data) {
                notes = decoded
            }
        }
    }
}
