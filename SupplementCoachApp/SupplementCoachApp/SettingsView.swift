import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var dataManager: DataManager
    @State private var notificationsEnabled = true
    @State private var smartTimingEnabled = true
    @State private var hapticsEnabled = true
    @State private var iCloudBackupEnabled = false
    @State private var showingPremium = false

    var body: some View {
        NavigationView {
            List {
                // My Supplements
                Section("My Supplements") {
                    ForEach(dataManager.supplements) { supplement in
                        NavigationLink {
                            SupplementDetailView(supplement: supplement)
                                .environmentObject(dataManager)
                        } label: {
                            HStack {
                                Text(supplement.icon)
                                    .font(.title3)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(supplement.name)
                                        .font(.body)

                                    Text(supplement.scheduledTime, style: .time)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                            }
                        }
                    }
                    .onDelete(perform: deleteSupplements)
                }

                // Reminders
                Section("Reminders") {
                    Toggle("Notifications", isOn: $notificationsEnabled)

                    if dataManager.isPremium {
                        Toggle("Smart timing", isOn: $smartTimingEnabled)
                    } else {
                        HStack {
                            Text("Smart timing")
                            Spacer()
                            Text("Premium")
                                .font(.caption)
                                .foregroundColor(.orange)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.orange.opacity(0.2))
                                .cornerRadius(4)
                        }
                    }

                    Toggle("Haptics", isOn: $hapticsEnabled)
                }

                // Data
                Section("Data") {
                    if dataManager.isPremium {
                        Toggle("iCloud Backup", isOn: $iCloudBackupEnabled)
                        Button("Export Data") {
                            exportData()
                        }
                    } else {
                        HStack {
                            Text("iCloud Backup")
                            Spacer()
                            Text("Premium")
                                .font(.caption)
                                .foregroundColor(.orange)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.orange.opacity(0.2))
                                .cornerRadius(4)
                        }

                        HStack {
                            Text("Export Data")
                            Spacer()
                            Text("Premium")
                                .font(.caption)
                                .foregroundColor(.orange)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.orange.opacity(0.2))
                                .cornerRadius(4)
                        }
                    }
                }

                // Premium
                if !dataManager.isPremium {
                    Section {
                        Button(action: { showingPremium = true }) {
                            HStack {
                                Text("✨ Unlock All Features")
                                    .foregroundColor(.orange)
                                    .fontWeight(.semibold)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                }

                // About
                Section("About") {
                    NavigationLink("Help & Tips") {
                        HelpView()
                    }

                    Button("Contact Support") {
                        contactSupport()
                    }

                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.gray)
                    }
                }
            }
            .navigationTitle("Settings")
        }
        .sheet(isPresented: $showingPremium) {
            PremiumView()
                .environmentObject(dataManager)
        }
    }

    func deleteSupplements(at offsets: IndexSet) {
        for index in offsets {
            let supplement = dataManager.supplements[index]
            dataManager.deleteSupplement(supplement)
        }
    }

    func exportData() {
        // In a real app, this would export to CSV or JSON
        print("Exporting data...")
    }

    func contactSupport() {
        // In a real app, this would open email or support form
        print("Opening support...")
    }
}

// MARK: - Supplement Detail View
struct SupplementDetailView: View {
    @EnvironmentObject var dataManager: DataManager
    @Environment(\.dismiss) var dismiss

    var supplement: Supplement
    @State private var name: String
    @State private var dosage: String
    @State private var scheduledTime: Date

    init(supplement: Supplement) {
        self.supplement = supplement
        _name = State(initialValue: supplement.name)
        _dosage = State(initialValue: supplement.dosage)
        _scheduledTime = State(initialValue: supplement.scheduledTime)
    }

    var body: some View {
        Form {
            Section("Details") {
                HStack {
                    Text("Icon")
                    Spacer()
                    Text(supplement.icon)
                        .font(.title)
                }

                TextField("Name", text: $name)

                TextField("Dosage", text: $dosage)
            }

            Section("Schedule") {
                DatePicker("Time", selection: $scheduledTime, displayedComponents: .hourAndMinute)
            }

            Section {
                Button("Save Changes") {
                    saveChanges()
                }
                .disabled(name.isEmpty)

                Button("Delete Supplement", role: .destructive) {
                    dataManager.deleteSupplement(supplement)
                    dismiss()
                }
            }
        }
        .navigationTitle("Edit Supplement")
        .navigationBarTitleDisplayMode(.inline)
    }

    func saveChanges() {
        var updated = supplement
        updated.name = name
        updated.dosage = dosage
        updated.scheduledTime = scheduledTime

        dataManager.updateSupplement(updated)
        dismiss()
    }
}

// MARK: - Help View
struct HelpView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                HelpSection(
                    icon: "💊",
                    title: "Getting Started",
                    description: "Add your supplements, set reminder times, and tap 'I took it' each day to build your streak."
                )

                HelpSection(
                    icon: "🔥",
                    title: "Building Streaks",
                    description: "Consistency is key! Your streak grows each day you log your supplements. Don't worry if you miss a day - just get back to it."
                )

                HelpSection(
                    icon: "📊",
                    title: "Tracking Progress",
                    description: "Check your Trends tab to see your calendar, completion rate, and insights about your energy and mood."
                )

                HelpSection(
                    icon: "⚡️",
                    title: "Energy & Mood",
                    description: "Log how you're feeling each day. Over time, you'll see patterns and correlations with your consistency."
                )

                HelpSection(
                    icon: "✨",
                    title: "Premium Features",
                    description: "Unlock unlimited supplements, advanced analytics, smart reminder timing, and more with a one-time purchase."
                )
            }
            .padding()
        }
        .navigationTitle("Help & Tips")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct HelpSection: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(icon)
                    .font(.title)

                Text(title)
                    .font(.headline)
            }

            Text(description)
                .font(.body)
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(12)
    }
}
