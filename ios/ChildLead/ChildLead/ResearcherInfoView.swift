import SwiftUI

struct ResearcherInfoView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Researcher Information")
                    .font(.largeTitle.weight(.semibold))

                Text("This app facilitates studies on leadership perception in children. Use the New Participant flow to register an anonymous ID and begin a session. Data is stored locally on the device in this early prototype.")

                VStack(alignment: .leading, spacing: 8) {
                    Label("Prototype build — not for clinical use", systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                    Label("No PII stored; use study IDs only", systemImage: "lock.fill")
                    Label("Export and consent workflows TBD", systemImage: "doc.plaintext")
                }
                .font(.callout)
                .padding()
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))

                Text("Next steps")
                    .font(.title2.weight(.semibold))
                VStack(alignment: .leading, spacing: 6) {
                    Text("• Researcher passcode gate")
                    Text("• Story mode with animations")
                    Text("• SwiftData/Core Data persistence")
                    Text("• CSV/JSON export")
                }
            }
            .padding()
        }
        .navigationTitle("Info")
    }
}

#Preview {
    NavigationStack {
        ResearcherInfoView()
    }
}


