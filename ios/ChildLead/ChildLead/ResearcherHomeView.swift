import SwiftUI

struct ResearcherHomeView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        VStack(spacing: 24) {
            Text("Child Lead Research")
                .font(.largeTitle.weight(.semibold))

            VStack(spacing: 12) {
                NavigationLink(value: Route.newParticipant) {
                    Label("New Participant", systemImage: "plus.circle.fill")
                        .font(.title2)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)

                NavigationLink(value: Route.participants) {
                    Label("Participants", systemImage: "person.3.fill")
                        .font(.title2)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }

            if appState.participants.isEmpty == false {
                List(appState.participants) { participant in
                    VStack(alignment: .leading) {
                        Text("ID: \(participant.id)")
                            .font(.headline)
                        if let age = participant.age {
                            Text("Age: \(age)")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .frame(maxHeight: 280)
            }

            Spacer()
        }
        .padding()
        .navigationDestination(for: Route.self) { route in
            switch route {
            case .newParticipant:
                NewParticipantView()
            case .participants:
                ParticipantsListView()
            }
        }
    }
}

enum Route: Hashable {
    case newParticipant
    case participants
}

#Preview {
    NavigationStack {
        ResearcherHomeView()
            .environmentObject(AppState())
    }
}


