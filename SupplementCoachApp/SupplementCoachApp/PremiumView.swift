import SwiftUI

struct PremiumView: View {
    @EnvironmentObject var dataManager: DataManager
    @Environment(\.dismiss) var dismiss
    @State private var showingSuccess = false

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 30) {
                // Close button
                HStack {
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                }
                .padding()

                // Header
                VStack(spacing: 16) {
                    Text("✨")
                        .font(.system(size: 60))

                    Text("Unlock Everything")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                }

                // Features
                VStack(alignment: .leading, spacing: 16) {
                    FeatureRow(icon: "infinity", text: "Unlimited supplements")
                    FeatureRow(icon: "chart.line.uptrend.xyaxis", text: "Full history & analytics")
                    FeatureRow(icon: "brain", text: "Smart reminder timing")
                    FeatureRow(icon: "sparkles", text: "Personalized coaching")
                    FeatureRow(icon: "icloud", text: "iCloud backup")
                    FeatureRow(icon: "square.and.arrow.up", text: "Export your data")
                    FeatureRow(icon: "gift", text: "All future updates")
                }
                .padding()
                .background(Color.gray.opacity(0.05))
                .cornerRadius(16)
                .padding(.horizontal)

                // Price
                VStack(spacing: 12) {
                    VStack(spacing: 4) {
                        Text("One-time payment")
                            .font(.headline)
                            .foregroundColor(.gray)

                        Text("$6.99")
                            .font(.system(size: 48, weight: .bold))

                        Text("Own it forever")
                            .font(.subheadline)
                            .foregroundColor(.gray)

                        Text("No subscriptions")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .background(Color.orange.opacity(0.1))
                    .cornerRadius(12)
                }
                .padding(.horizontal)

                // Purchase button
                Button(action: purchasePremium) {
                    Text("Unlock Now")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(12)
                }
                .padding(.horizontal)

                // Restore
                Button(action: {}) {
                    Text("Restore Purchase")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }

                Spacer()
            }
        }
        .alert("Success!", isPresented: $showingSuccess) {
            Button("OK") {
                dismiss()
            }
        } message: {
            Text("You now have access to all premium features!")
        }
    }

    func purchasePremium() {
        // In a real app, this would trigger StoreKit purchase
        // For prototype, just unlock immediately
        dataManager.unlockPremium()
        showingSuccess = true

        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.orange)
                .frame(width: 24)

            Text(text)
                .font(.body)

            Spacer()

            Image(systemName: "checkmark")
                .foregroundColor(.green)
        }
    }
}
