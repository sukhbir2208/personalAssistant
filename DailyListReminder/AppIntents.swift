import AppIntents
import CoreData

@available(iOS 16.0, *)
struct AddReminderIntent: AppIntent {
    static var title: LocalizedStringResource = "Add to Daily List"
    static var description = IntentDescription("Add a new reminder to your daily list")
    
    @Parameter(title: "Reminder Text")
    var reminderText: String
    
    func perform() async throws -> some IntentResult {
        let context = PersistenceController.shared.container.viewContext
        
        let newReminder = ReminderItem(context: context)
        newReminder.id = UUID()
        newReminder.text = reminderText
        newReminder.createdAt = Date()
        newReminder.isDone = false
        
        do {
            try context.save()
            return .result(dialog: "Added '\(reminderText)' to your daily list")
        } catch {
            throw error
        }
    }
}

@available(iOS 16.0, *)
struct AppShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: AddReminderIntent(),
            phrases: [
                "Add to daily list \(\.$reminderText)",
                "Add \(\.$reminderText) to my daily list",
                "Remind me to \(\.$reminderText)"
            ],
            shortTitle: "Add Reminder",
            systemImageName: "plus.circle"
        )
    }
}
