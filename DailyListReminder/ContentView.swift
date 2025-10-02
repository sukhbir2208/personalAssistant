import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \ReminderItem.createdAt, ascending: false)],
        animation: .default)
    private var reminders: FetchedResults<ReminderItem>
    
    @State private var newReminderText = ""
    @State private var isListening = false
    @StateObject private var speechRecognizer = SpeechRecognizer()
    
    var body: some View {
        NavigationView {
            VStack {
                // Add Reminder Section
                VStack(spacing: 16) {
                    HStack {
                        TextField("Add new reminder...", text: $newReminderText)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .onSubmit {
                                addReminder(text: newReminderText)
                            }
                        
                        Button(action: {
                            addReminder(text: newReminderText)
                        }) {
                            Image(systemName: "plus.circle.fill")
                                .foregroundColor(.blue)
                                .font(.title2)
                        }
                        .disabled(newReminderText.isEmpty)
                    }
                    
                    // Voice Input Button
                    Button(action: {
                        if isListening {
                            speechRecognizer.stopTranscribing()
                        } else {
                            speechRecognizer.startTranscribing()
                        }
                        isListening.toggle()
                    }) {
                        HStack {
                            Image(systemName: isListening ? "mic.fill" : "mic")
                            Text(isListening ? "Stop Listening" : "Voice Add")
                        }
                        .foregroundColor(.white)
                        .padding()
                        .background(isListening ? Color.red : Color.blue)
                        .cornerRadius(10)
                    }
                }
                .padding()
                
                Divider()
                
                // Reminders List
                List {
                    ForEach(reminders) { reminder in
                        ReminderRowView(reminder: reminder)
                    }
                    .onDelete(perform: deleteReminders)
                }
            }
            .navigationTitle("Daily List")
            .navigationBarTitleDisplayMode(.large)
        }
        .onReceive(speechRecognizer.$transcript) { transcript in
            if !transcript.isEmpty && !isListening {
                newReminderText = transcript
            }
        }
    }
    
    private func addReminder(text: String) {
        guard !text.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        
        withAnimation {
            let newReminder = ReminderItem(context: viewContext)
            newReminder.id = UUID()
            newReminder.text = text.trimmingCharacters(in: .whitespaces)
            newReminder.createdAt = Date()
            newReminder.isDone = false
            
            do {
                try viewContext.save()
                newReminderText = ""
            } catch {
                print("Error saving reminder: \(error)")
            }
        }
    }
    
    private func deleteReminders(offsets: IndexSet) {
        withAnimation {
            offsets.map { reminders[$0] }.forEach(viewContext.delete)
            
            do {
                try viewContext.save()
            } catch {
                print("Error deleting reminder: \(error)")
            }
        }
    }
}

struct ReminderRowView: View {
    @ObservedObject var reminder: ReminderItem
    @Environment(\.managedObjectContext) private var viewContext
    
    var body: some View {
        HStack {
            Button(action: {
                toggleDone()
            }) {
                Image(systemName: reminder.isDone ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(reminder.isDone ? .green : .gray)
                    .font(.title2)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(reminder.text ?? "")
                    .strikethrough(reminder.isDone)
                    .foregroundColor(reminder.isDone ? .secondary : .primary)
                
                Text(DateFormatter.timeFormatter.string(from: reminder.createdAt ?? Date()))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
    
    private func toggleDone() {
        withAnimation {
            reminder.isDone.toggle()
            
            do {
                try viewContext.save()
            } catch {
                print("Error updating reminder: \(error)")
            }
        }
    }
}

extension DateFormatter {
    static let timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter
    }()
}

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
