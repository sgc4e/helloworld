import SwiftUI
import Foundation
import UserNotifications

class DataManager: ObservableObject {
    @Published var supplements: [Supplement] = []
    @Published var dailyLogs: [DailyLog] = []
    @Published var hasCompletedOnboarding: Bool = false
    @Published var isPremium: Bool = false

    private let supplementsKey = "supplements"
    private let logsKey = "dailyLogs"
    private let onboardingKey = "hasCompletedOnboarding"
    private let premiumKey = "isPremium"

    init() {
        loadData()
        requestNotificationPermissions()
    }

    // MARK: - Data Persistence
    func loadData() {
        if let supplementsData = UserDefaults.standard.data(forKey: supplementsKey),
           let decoded = try? JSONDecoder().decode([Supplement].self, from: supplementsData) {
            supplements = decoded
        }

        if let logsData = UserDefaults.standard.data(forKey: logsKey),
           let decoded = try? JSONDecoder().decode([DailyLog].self, from: logsData) {
            dailyLogs = decoded
        }

        hasCompletedOnboarding = UserDefaults.standard.bool(forKey: onboardingKey)
        isPremium = UserDefaults.standard.bool(forKey: premiumKey)
    }

    func saveData() {
        if let encoded = try? JSONEncoder().encode(supplements) {
            UserDefaults.standard.set(encoded, forKey: supplementsKey)
        }

        if let encoded = try? JSONEncoder().encode(dailyLogs) {
            UserDefaults.standard.set(encoded, forKey: logsKey)
        }

        UserDefaults.standard.set(hasCompletedOnboarding, forKey: onboardingKey)
        UserDefaults.standard.set(isPremium, forKey: premiumKey)
    }

    // MARK: - Supplement Management
    func addSupplement(_ supplement: Supplement) {
        supplements.append(supplement)
        scheduleNotification(for: supplement)
        saveData()
    }

    func deleteSupplement(_ supplement: Supplement) {
        supplements.removeAll { $0.id == supplement.id }
        cancelNotification(for: supplement)
        saveData()
    }

    func updateSupplement(_ supplement: Supplement) {
        if let index = supplements.firstIndex(where: { $0.id == supplement.id }) {
            supplements[index] = supplement
            cancelNotification(for: supplement)
            scheduleNotification(for: supplement)
            saveData()
        }
    }

    // MARK: - Logging
    func logSupplement(_ supplement: Supplement, taken: Bool = true) {
        let log = DailyLog(
            date: Date(),
            supplementId: supplement.id,
            taken: taken,
            takenAt: taken ? Date() : nil
        )
        dailyLogs.append(log)
        saveData()
    }

    func updateDailyFeeling(energy: Int?, mood: Int?) {
        let today = Calendar.current.startOfDay(for: Date())

        // Find or create today's feeling log
        if let index = dailyLogs.firstIndex(where: {
            Calendar.current.isDate($0.date, inSameDayAs: today) && $0.energyLevel != nil
        }) {
            dailyLogs[index].energyLevel = energy
            dailyLogs[index].moodLevel = mood
        } else {
            // Create a general feeling log (not tied to specific supplement)
            let log = DailyLog(
                date: today,
                supplementId: UUID(), // Dummy ID for feeling logs
                taken: false,
                energyLevel: energy,
                moodLevel: mood
            )
            dailyLogs.append(log)
        }
        saveData()
    }

    // MARK: - Analytics
    func getCurrentStreak() -> Int {
        let calendar = Calendar.current
        var streak = 0
        var currentDate = Date()

        while true {
            let dayStart = calendar.startOfDay(for: currentDate)
            let hasLog = dailyLogs.contains { log in
                calendar.isDate(log.date, inSameDayAs: dayStart) && log.taken
            }

            if hasLog {
                streak += 1
                currentDate = calendar.date(byAdding: .day, value: -1, to: currentDate)!
            } else {
                // Check if it's today and no log yet - don't break streak
                if calendar.isDateInToday(currentDate) && streak > 0 {
                    currentDate = calendar.date(byAdding: .day, value: -1, to: currentDate)!
                    continue
                }
                break
            }
        }

        return streak
    }

    func getCompletionRate(for days: Int = 30) -> Double {
        let calendar = Calendar.current
        let endDate = Date()
        let startDate = calendar.date(byAdding: .day, value: -days, to: endDate)!

        var completedDays = 0
        var totalDays = 0

        var currentDate = startDate
        while currentDate <= endDate {
            let dayStart = calendar.startOfDay(for: currentDate)
            let hasLog = dailyLogs.contains { log in
                calendar.isDate(log.date, inSameDayAs: dayStart) && log.taken
            }

            if hasLog {
                completedDays += 1
            }
            totalDays += 1

            currentDate = calendar.date(byAdding: .day, value: 1, to: currentDate)!
        }

        return totalDays > 0 ? Double(completedDays) / Double(totalDays) : 0
    }

    func getTodaysLogs() -> [DailyLog] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        return dailyLogs.filter { log in
            calendar.isDate(log.date, inSameDayAs: today)
        }
    }

    func hasLoggedToday(for supplement: Supplement) -> Bool {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        return dailyLogs.contains { log in
            log.supplementId == supplement.id &&
            calendar.isDate(log.date, inSameDayAs: today) &&
            log.taken
        }
    }

    // MARK: - Notifications
    func requestNotificationPermissions() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
            if granted {
                print("Notification permission granted")
            }
        }
    }

    func scheduleNotification(for supplement: Supplement) {
        let content = UNMutableNotificationContent()
        content.title = "Time for your vitamins! ☀️"
        content.body = "Don't forget your \(supplement.name)"
        content.sound = .default

        let components = Calendar.current.dateComponents([.hour, .minute], from: supplement.scheduledTime)
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)

        let request = UNNotificationRequest(
            identifier: supplement.id.uuidString,
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }

    func cancelNotification(for supplement: Supplement) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [supplement.id.uuidString])
    }

    // MARK: - Onboarding
    func completeOnboarding() {
        hasCompletedOnboarding = true
        saveData()
    }

    // MARK: - Premium
    func unlockPremium() {
        isPremium = true
        saveData()
    }

    // Free tier limits
    var canAddMoreSupplements: Bool {
        return isPremium || supplements.count < 2
    }

    var canViewFullHistory: Bool {
        return isPremium
    }
}
