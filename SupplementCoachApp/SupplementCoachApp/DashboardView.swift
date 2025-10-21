import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var dataManager: DataManager
    @State private var selectedEnergy: Int = 3
    @State private var selectedMood: Int = 3
    @State private var showingAddSupplement = false
    @State private var showingPremium = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Greeting
                    VStack(alignment: .leading, spacing: 4) {
                        Text(greeting)
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text(Date(), style: .date)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal)

                    // Streak Card
                    streakCard

                    // Today's Supplements
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Today's Supplements")
                            .font(.headline)
                            .padding(.horizontal)

                        if dataManager.supplements.isEmpty {
                            emptyStateView
                        } else {
                            ForEach(dataManager.supplements) { supplement in
                                SupplementCard(supplement: supplement)
                                    .padding(.horizontal)
                            }
                        }
                    }

                    // Feeling Check-in
                    feelingCheckIn

                    // Add Supplement Button
                    Button(action: {
                        if dataManager.canAddMoreSupplements {
                            showingAddSupplement = true
                        } else {
                            showingPremium = true
                        }
                    }) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                            Text("Add Supplement")
                        }
                        .font(.headline)
                        .foregroundColor(.orange)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange.opacity(0.1))
                        .cornerRadius(12)
                    }
                    .padding(.horizontal)

                    Spacer(minLength: 20)
                }
                .padding(.vertical)
            }
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $showingAddSupplement) {
            AddSupplementView()
                .environmentObject(dataManager)
        }
        .sheet(isPresented: $showingPremium) {
            PremiumView()
                .environmentObject(dataManager)
        }
    }

    // MARK: - Greeting
    var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 0..<12: return "Good morning! ☀️"
        case 12..<17: return "Good afternoon! 🌤️"
        default: return "Good evening! 🌙"
        }
    }

    // MARK: - Streak Card
    var streakCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("YOUR STREAK")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.gray)

                Spacer()

                Text("🔥")
                    .font(.title2)
            }

            Text("\(dataManager.getCurrentStreak()) days")
                .font(.system(size: 36, weight: .bold))

            // Progress bar
            let rate = dataManager.getCompletionRate(for: 30)
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 8)

                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                colors: [Color.orange, Color.yellow],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * rate, height: 8)
                }
            }
            .frame(height: 8)

            Text("\(Int(rate * 100))% this month")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.orange.opacity(0.1))
        .cornerRadius(16)
        .padding(.horizontal)
    }

    // MARK: - Empty State
    var emptyStateView: some View {
        VStack(spacing: 16) {
            Text("💊")
                .font(.system(size: 50))

            Text("No supplements yet")
                .font(.headline)
                .foregroundColor(.gray)

            Text("Add your first supplement to get started")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }

    // MARK: - Feeling Check-in
    var feelingCheckIn: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("How are you feeling?")
                .font(.headline)
                .padding(.horizontal)

            VStack(spacing: 16) {
                // Energy
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Energy")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        Spacer()
                        Text("⚡️")
                    }

                    HStack(spacing: 12) {
                        ForEach(1...5, id: \.self) { level in
                            Circle()
                                .fill(selectedEnergy >= level ? Color.orange : Color.gray.opacity(0.3))
                                .frame(width: 40, height: 40)
                                .onTapGesture {
                                    selectedEnergy = level
                                    dataManager.updateDailyFeeling(energy: selectedEnergy, mood: selectedMood)
                                }
                        }
                    }
                }

                Divider()

                // Mood
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Mood")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        Spacer()
                    }

                    HStack(spacing: 8) {
                        ForEach([("😴", 1), ("😐", 2), ("🙂", 3), ("😊", 4), ("🤩", 5)], id: \.1) { emoji, level in
                            Text(emoji)
                                .font(.system(size: 32))
                                .opacity(selectedMood >= level ? 1.0 : 0.3)
                                .onTapGesture {
                                    selectedMood = level
                                    dataManager.updateDailyFeeling(energy: selectedEnergy, mood: selectedMood)
                                }
                        }
                    }
                }
            }
            .padding()
            .background(Color.gray.opacity(0.05))
            .cornerRadius(12)
            .padding(.horizontal)
        }
    }
}

// MARK: - Supplement Card
struct SupplementCard: View {
    @EnvironmentObject var dataManager: DataManager
    let supplement: Supplement
    @State private var isLogged = false
    @State private var showConfetti = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(supplement.icon)
                    .font(.system(size: 30))

                VStack(alignment: .leading, spacing: 4) {
                    Text(supplement.name)
                        .font(.headline)

                    Text(supplement.dosage)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }

                Spacer()

                Text(supplement.scheduledTime, style: .time)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            if dataManager.hasLoggedToday(for: supplement) || isLogged {
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                    Text("Logged!")
                        .font(.subheadline)
                        .foregroundColor(.green)
                    Text("🎉")
                }
            } else {
                Button(action: logSupplement) {
                    Text("I took it")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(supplement.uiColor)
                        .cornerRadius(8)
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        .onAppear {
            isLogged = dataManager.hasLoggedToday(for: supplement)
        }
    }

    func logSupplement() {
        withAnimation {
            isLogged = true
            dataManager.logSupplement(supplement)
        }

        // Haptic feedback
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
}
