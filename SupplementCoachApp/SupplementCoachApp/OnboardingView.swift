import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var dataManager: DataManager
    @State private var currentStep = 0
    @State private var selectedSupplement: PredefinedSupplement?
    @State private var scheduledTime = Date()

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 30) {
                if currentStep == 0 {
                    welcomeView
                } else if currentStep == 1 {
                    selectSupplementView
                } else if currentStep == 2 {
                    setTimeView
                } else if currentStep == 3 {
                    completeView
                }
            }
            .padding()
        }
    }

    // MARK: - Welcome
    var welcomeView: some View {
        VStack(spacing: 40) {
            Spacer()

            Text("☀️")
                .font(.system(size: 80))

            VStack(spacing: 16) {
                Text("Welcome to Your")
                    .font(.title)
                    .fontWeight(.medium)

                Text("Supplement Coach")
                    .font(.largeTitle)
                    .fontWeight(.bold)
            }

            Text("Your friendly coach for staying\nconsistent with your supplements")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)

            Spacer()

            Button(action: { withAnimation { currentStep = 1 } }) {
                Text("Get Started")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(12)
            }
        }
    }

    // MARK: - Select Supplement
    var selectSupplementView: some View {
        VStack(spacing: 30) {
            HStack {
                Button(action: { withAnimation { currentStep = 0 } }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.primary)
                }
                Spacer()
            }

            VStack(spacing: 8) {
                Text("What supplements do")
                    .font(.title2)
                Text("you take?")
                    .font(.title2)
                    .fontWeight(.bold)
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                ForEach(PredefinedSupplement.catalog, id: \.name) { supplement in
                    SupplementCatalogCard(
                        supplement: supplement,
                        isSelected: selectedSupplement?.name == supplement.name
                    )
                    .onTapGesture {
                        selectedSupplement = supplement
                    }
                }
            }

            Spacer()

            Button(action: {
                if selectedSupplement != nil {
                    withAnimation { currentStep = 2 }
                }
            }) {
                Text("Next")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(selectedSupplement != nil ? Color.orange : Color.gray)
                    .cornerRadius(12)
            }
            .disabled(selectedSupplement == nil)
        }
    }

    // MARK: - Set Time
    var setTimeView: some View {
        VStack(spacing: 30) {
            HStack {
                Button(action: { withAnimation { currentStep = 1 } }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.primary)
                }
                Spacer()
            }

            VStack(spacing: 8) {
                Text("When do you want to")
                    .font(.title2)
                Text("take \(selectedSupplement?.name ?? "your supplement")?")
                    .font(.title2)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
            }

            DatePicker("", selection: $scheduledTime, displayedComponents: .hourAndMinute)
                .datePickerStyle(.wheel)
                .labelsHidden()

            if let timing = selectedSupplement?.timing {
                HStack {
                    Text("💡")
                    Text("Most people take it \(timing.lowercased())")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color.orange.opacity(0.1))
                .cornerRadius(8)
            }

            Spacer()

            Button(action: addSupplementAndContinue) {
                Text("Done")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(12)
            }
        }
    }

    // MARK: - Complete
    var completeView: some View {
        VStack(spacing: 40) {
            Spacer()

            Text("✨")
                .font(.system(size: 80))

            Text("You're all set!")
                .font(.largeTitle)
                .fontWeight(.bold)

            VStack(spacing: 12) {
                Text("We'll remind you at")
                    .font(.body)
                    .foregroundColor(.gray)

                Text(scheduledTime, style: .time)
                    .font(.title2)
                    .fontWeight(.semibold)
            }

            Text("Tap to log when you've\ntaken your vitamins")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)

            Spacer()

            Button(action: {
                dataManager.completeOnboarding()
            }) {
                Text("Start Tracking")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(12)
            }
        }
    }

    // MARK: - Helper
    func addSupplementAndContinue() {
        guard let selected = selectedSupplement else { return }

        let supplement = Supplement(
            name: selected.name,
            dosage: selected.dosage,
            color: selected.color,
            icon: selected.icon,
            scheduledTime: scheduledTime,
            isCustom: false
        )

        dataManager.addSupplement(supplement)
        withAnimation { currentStep = 3 }
    }
}

// MARK: - Supplement Catalog Card
struct SupplementCatalogCard: View {
    let supplement: PredefinedSupplement
    let isSelected: Bool

    var body: some View {
        VStack(spacing: 12) {
            Text(supplement.icon)
                .font(.system(size: 50))

            Text(supplement.name)
                .font(.headline)
                .foregroundColor(.primary)

            Text(supplement.dosage)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(isSelected ? Color.orange.opacity(0.2) : Color.gray.opacity(0.1))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.orange : Color.clear, lineWidth: 2)
        )
    }
}
