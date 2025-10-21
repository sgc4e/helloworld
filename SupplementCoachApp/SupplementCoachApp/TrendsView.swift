import SwiftUI

struct TrendsView: View {
    @EnvironmentObject var dataManager: DataManager

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Monthly Progress
                    monthlyProgressCard

                    // Calendar View
                    calendarView

                    // Energy Trend (Premium)
                    if dataManager.isPremium {
                        energyTrendCard
                    } else {
                        premiumUpsellCard
                    }

                    Spacer(minLength: 20)
                }
                .padding()
            }
            .navigationTitle("Your Progress")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    // MARK: - Monthly Progress
    var monthlyProgressCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("This Month")
                .font(.headline)

            let rate = dataManager.getCompletionRate(for: 30)
            let days = Int(rate * 30)

            // Progress Bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 12)

                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                colors: [Color.orange, Color.yellow],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * rate, height: 12)
                }
            }
            .frame(height: 12)

            HStack {
                Text("\(Int(rate * 100))%")
                    .font(.system(size: 32, weight: .bold))

                Spacer()

                Text("\(days) of 30 days")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color.orange.opacity(0.1))
        .cornerRadius(16)
    }

    // MARK: - Calendar
    var calendarView: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Calendar View")
                .font(.headline)

            // Simple last 4 weeks visualization
            VStack(spacing: 8) {
                ForEach(0..<4) { week in
                    HStack(spacing: 8) {
                        ForEach(0..<7) { day in
                            let daysAgo = (3 - week) * 7 + (6 - day)
                            let date = Calendar.current.date(byAdding: .day, value: -daysAgo, to: Date())!
                            let hasLog = dataManager.dailyLogs.contains { log in
                                Calendar.current.isDate(log.date, inSameDayAs: date) && log.taken
                            }

                            Circle()
                                .fill(hasLog ? Color.green : Color.gray.opacity(0.2))
                                .frame(width: 35, height: 35)
                                .overlay(
                                    Calendar.current.isDateInToday(date) ?
                                    Circle().stroke(Color.orange, lineWidth: 2) : nil
                                )
                        }
                    }
                }
            }

            HStack(spacing: 12) {
                HStack(spacing: 4) {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 12, height: 12)
                    Text("Completed")
                        .font(.caption)
                        .foregroundColor(.gray)
                }

                HStack(spacing: 4) {
                    Circle()
                        .stroke(Color.orange, lineWidth: 2)
                        .frame(width: 12, height: 12)
                    Text("Today")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(16)
    }

    // MARK: - Energy Trend
    var energyTrendCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("How You're Feeling")
                    .font(.headline)

                Spacer()

                Text("Energy ⚡️")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            // Simple trend line visualization
            GeometryReader { geometry in
                Path { path in
                    let width = geometry.size.width
                    let height = geometry.size.height

                    // Mock data points
                    let points: [CGFloat] = [0.6, 0.7, 0.5, 0.8, 0.9, 0.7, 0.8]

                    path.move(to: CGPoint(x: 0, y: height - (points[0] * height)))

                    for (index, point) in points.enumerated() {
                        let x = (width / CGFloat(points.count - 1)) * CGFloat(index)
                        let y = height - (point * height)
                        path.addLine(to: CGPoint(x: x, y: y))
                    }
                }
                .stroke(Color.orange, lineWidth: 2)
            }
            .frame(height: 100)

            HStack {
                Text("7d")
                    .font(.caption)
                    .foregroundColor(.gray)
                Spacer()
                Text("14d")
                    .font(.caption)
                    .foregroundColor(.gray)
                Spacer()
                Text("21d")
                    .font(.caption)
                    .foregroundColor(.gray)
                Spacer()
                Text("30d")
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            HStack {
                Text("💡")
                Text("Your energy is 25% higher on weeks you stay consistent")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(8)
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(16)
    }

    // MARK: - Premium Upsell
    var premiumUpsellCard: some View {
        VStack(spacing: 16) {
            Text("✨")
                .font(.system(size: 50))

            Text("Unlock Advanced Analytics")
                .font(.headline)

            Text("See how your energy, mood, and sleep correlate with your consistency")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)

            NavigationLink(destination: PremiumView()) {
                Text("Learn More")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(12)
            }
        }
        .padding()
        .background(Color.orange.opacity(0.1))
        .cornerRadius(16)
    }
}
