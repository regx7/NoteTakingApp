//
//  ContentView.swift
//  NoteTakingApp
//
//  Created by Regie Lopez on 2/13/26.
//
import SwiftUI

struct ContentView: View {
    // Connect to the ViewModel
    @StateObject var viewModel = NotesViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Customization 2: Gradient Background (Bonus Points)
                LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.white]), startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                
                List {
                    ForEach(viewModel.notes) { note in
                        NavigationLink(destination: AddEditNoteView(viewModel: viewModel, noteToEdit: note)) {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(note.title)
                                        .font(.headline)
                                        // Visual Indicator: Strikethrough if completed
                                        .strikethrough(note.isCompleted, color: .gray)
                                        .foregroundColor(note.isCompleted ? .gray : .primary)
                                    
                                    Text(note.content)
                                        .font(.subheadline)
                                        .lineLimit(1)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                // Button to toggle completion
                                Button(action: {
                                    viewModel.toggleCompletion(note: note)
                                }) {
                                    Image(systemName: note.isCompleted ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(note.isCompleted ? .green : .gray)
                                        .font(.system(size: 24))
                                }
                                .buttonStyle(BorderlessButtonStyle()) // Prevents clicking the row when clicking the button
                            }
                        }
                    }
                    .onDelete(perform: viewModel.deleteNote)
                }
                .scrollContentBackground(.hidden) // Makes list transparent so gradient shows
            }
            .navigationTitle("My Notes")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: AddEditNoteView(viewModel: viewModel, noteToEdit: nil)) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
        }
    }
}
