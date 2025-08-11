import SwiftUI

struct NewParticipantView: View {
    @EnvironmentObject private var appState: AppState
    @Environment(\.dismiss) private var dismiss

    @State private var participantId: String = ""
    @State private var ageText: String = ""

    var body: some View {
        Form {
            Section("Participant") {
                TextField("ID (required)", text: $participantId)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                TextField("Age (optional)", text: $ageText)
                    .keyboardType(.numberPad)
            }
            Section {
                Button {
                    createParticipant()
                } label: {
                    Label("Save Participant", systemImage: "checkmark.circle.fill")
                }
                .disabled(participantId.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        .navigationTitle("New Participant")
    }

    private func createParticipant() {
        let age = Int(ageText.trimmingCharacters(in: .whitespaces))
        let participant = Participant(id: participantId.trimmingCharacters(in: .whitespaces), age: age)
        appState.addParticipant(participant)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        NewParticipantView()
            .environmentObject(AppState())
    }
}


