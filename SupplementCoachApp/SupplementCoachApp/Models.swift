import SwiftUI
import Foundation

// MARK: - Supplement Model
struct Supplement: Identifiable, Codable, Hashable {
    var id = UUID()
    var name: String
    var dosage: String
    var color: String // Store as hex string
    var icon: String
    var scheduledTime: Date
    var isCustom: Bool

    var uiColor: Color {
        Color(hex: color) ?? .orange
    }
}

// MARK: - Daily Log Model
struct DailyLog: Identifiable, Codable {
    var id = UUID()
    var date: Date
    var supplementId: UUID
    var taken: Bool
    var takenAt: Date?
    var energyLevel: Int? // 1-5
    var moodLevel: Int? // 1-5
    var sleepHours: Double?
    var notes: String?
}

// MARK: - Predefined Supplements
struct PredefinedSupplement {
    let name: String
    let dosage: String
    let color: String
    let icon: String
    let timing: String
    let benefits: String

    static let catalog: [PredefinedSupplement] = [
        PredefinedSupplement(
            name: "Vitamin D",
            dosage: "1000 IU",
            color: "FF8A65",
            icon: "🟠",
            timing: "Morning with breakfast",
            benefits: "Supports bone health and immune function"
        ),
        PredefinedSupplement(
            name: "Magnesium",
            dosage: "400 mg",
            color: "64B5F6",
            icon: "🔵",
            timing: "Evening before bed",
            benefits: "Promotes relaxation and better sleep"
        ),
        PredefinedSupplement(
            name: "Omega-3",
            dosage: "1000 mg",
            color: "FFD54F",
            icon: "🟡",
            timing: "With meals",
            benefits: "Supports heart and brain health"
        ),
        PredefinedSupplement(
            name: "Vitamin B12",
            dosage: "500 mcg",
            color: "66BB6A",
            icon: "🟢",
            timing: "Morning",
            benefits: "Boosts energy and supports nerve function"
        ),
        PredefinedSupplement(
            name: "Vitamin C",
            dosage: "1000 mg",
            color: "FF6F00",
            icon: "🟠",
            timing: "Morning",
            benefits: "Supports immune system"
        ),
        PredefinedSupplement(
            name: "Zinc",
            dosage: "15 mg",
            color: "90A4AE",
            icon: "⚪️",
            timing: "With food",
            benefits: "Immune support and wound healing"
        )
    ]
}

// MARK: - Color Extension
extension Color {
    init?(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0

        guard Scanner(string: hexSanitized).scanHexInt64(&rgb) else { return nil }

        let r = Double((rgb & 0xFF0000) >> 16) / 255.0
        let g = Double((rgb & 0x00FF00) >> 8) / 255.0
        let b = Double(rgb & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b)
    }
}
