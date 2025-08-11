import SwiftUI

struct ParticipantsListView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        List {
            ForEach(appState.participants) { participant in
                VStack(alignment: .leading) {
                    Text(participant.id)
                        .font(.headline)
                    if let age = participant.age {
                        Text("Age: \(age)")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .onDelete(perform: appState.deleteParticipants)
        }
        .navigationTitle("Participants")
        .toolbar { EditButton() }
    }
}

#Preview {
    NavigationStack {
        ParticipantsListView()
            .environmentObject(AppState())
    }
}


