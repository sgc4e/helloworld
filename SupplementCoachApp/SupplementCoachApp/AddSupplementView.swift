import SwiftUI

struct AddSupplementView: View {
    @EnvironmentObject var dataManager: DataManager
    @Environment(\.dismiss) var dismiss

    @State private var showingCatalog = true
    @State private var selectedPredefined: PredefinedSupplement?

    // Custom supplement fields
    @State private var customName = ""
    @State private var customDosage = ""
    @State private var customIcon = "🟠"
    @State private var customColor = "FF8A65"
    @State private var scheduledTime = Date()

    let availableIcons = ["🟠", "🔵", "🟢", "🟡", "🟣", "⚪️", "⚫️", "🔴"]
    let availableColors = ["FF8A65", "64B5F6", "66BB6A", "FFD54F", "AB47BC", "E0E0E0", "616161", "EF5350"]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Toggle between catalog and custom
                    Picker("Type", selection: $showingCatalog) {
                        Text("Catalog").tag(true)
                        Text("Custom").tag(false)
                    }
                    .pickerStyle(.segmented)
                    .padding()

                    if showingCatalog {
                        catalogView
                    } else {
                        customView
                    }

                    Spacer()
                }
            }
            .navigationTitle("Add Supplement")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Add") {
                        addSupplement()
                    }
                    .disabled(!canAdd)
                }
            }
        }
    }

    // MARK: - Catalog View
    var catalogView: some View {
        VStack(spacing: 20) {
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                ForEach(PredefinedSupplement.catalog, id: \.name) { supplement in
                    SupplementCatalogCard(
                        supplement: supplement,
                        isSelected: selectedPredefined?.name == supplement.name
                    )
                    .onTapGesture {
                        selectedPredefined = supplement
                    }
                }
            }
            .padding(.horizontal)

            if selectedPredefined != nil {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Schedule")
                        .font(.headline)

                    DatePicker("Time", selection: $scheduledTime, displayedComponents: .hourAndMinute)
                        .datePickerStyle(.compact)

                    if let timing = selectedPredefined?.timing {
                        HStack {
                            Text("💡")
                            Text("Suggested: \(timing)")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.orange.opacity(0.1))
                        .cornerRadius(8)
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.05))
                .cornerRadius(12)
                .padding(.horizontal)
            }
        }
    }

    // MARK: - Custom View
    var customView: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Name
            VStack(alignment: .leading, spacing: 8) {
                Text("Name")
                    .font(.headline)

                TextField("e.g., Vitamin C", text: $customName)
                    .textFieldStyle(.roundedBorder)
            }

            // Dosage
            VStack(alignment: .leading, spacing: 8) {
                Text("Dosage (optional)")
                    .font(.headline)

                TextField("e.g., 1000 mg", text: $customDosage)
                    .textFieldStyle(.roundedBorder)
            }

            // Icon & Color
            VStack(alignment: .leading, spacing: 8) {
                Text("Icon & Color")
                    .font(.headline)

                LazyVGrid(columns: [GridItem(.adaptive(minimum: 50))], spacing: 12) {
                    ForEach(Array(zip(availableIcons, availableColors)), id: \.0) { icon, color in
                        ZStack {
                            Circle()
                                .fill(Color(hex: color) ?? .gray)
                                .frame(width: 50, height: 50)

                            Text(icon)
                                .font(.title2)
                        }
                        .overlay(
                            Circle()
                                .stroke(
                                    customIcon == icon && customColor == color ? Color.blue : Color.clear,
                                    lineWidth: 3
                                )
                        )
                        .onTapGesture {
                            customIcon = icon
                            customColor = color
                        }
                    }
                }
            }

            // Time
            VStack(alignment: .leading, spacing: 8) {
                Text("Time")
                    .font(.headline)

                DatePicker("Scheduled time", selection: $scheduledTime, displayedComponents: .hourAndMinute)
                    .datePickerStyle(.compact)
            }
        }
        .padding()
    }

    // MARK: - Helpers
    var canAdd: Bool {
        if showingCatalog {
            return selectedPredefined != nil
        } else {
            return !customName.isEmpty
        }
    }

    func addSupplement() {
        let supplement: Supplement

        if showingCatalog, let selected = selectedPredefined {
            supplement = Supplement(
                name: selected.name,
                dosage: selected.dosage,
                color: selected.color,
                icon: selected.icon,
                scheduledTime: scheduledTime,
                isCustom: false
            )
        } else {
            supplement = Supplement(
                name: customName,
                dosage: customDosage.isEmpty ? "Custom" : customDosage,
                color: customColor,
                icon: customIcon,
                scheduledTime: scheduledTime,
                isCustom: true
            )
        }

        dataManager.addSupplement(supplement)
        dismiss()
    }
}
