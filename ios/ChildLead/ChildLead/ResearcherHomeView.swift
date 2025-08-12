import SwiftUI

struct ResearcherHomeView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.blue.opacity(0.25), Color.purple.opacity(0.25)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 28) {
                VStack(spacing: 8) {
                    Image(systemName: "person.3.sequence.fill")
                        .symbolRenderingMode(.hierarchical)
                        .font(.system(size: 56))
                        .foregroundStyle(.tint)
                    Text("Child Lead Research")
                        .font(.largeTitle.weight(.semibold))
                }

                VStack(spacing: 14) {
                    NavigationLink(value: Route.newParticipant) {
                        Label("New Participant", systemImage: "plus.circle.fill")
                            .font(.title2)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)

                    NavigationLink(value: Route.participants) {
                        Label("Participants", systemImage: "person.3.fill")
                            .font(.title2)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.large)

                    NavigationLink(value: Route.researcherInfo) {
                        Label("Researcher Info", systemImage: "info.circle")
                            .font(.title3)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                }

                if appState.participants.isEmpty == false {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Recent Participants")
                            .font(.headline)
                        List(appState.participants) { participant in
                            VStack(alignment: .leading) {
                                Text("ID: \(participant.id)")
                                    .font(.subheadline.weight(.semibold))
                                if let age = participant.age {
                                    Text("Age: \(age)")
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                        .listStyle(.plain)
                        .frame(maxHeight: 260)
                    }
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                }

                Spacer()
            }
            .padding()
        }
        .navigationDestination(for: Route.self) { route in
            switch route {
            case .newParticipant:
                NewParticipantView()
            case .participants:
                ParticipantsListView()
            case .researcherInfo:
                ResearcherInfoView()
            }
        }
    }
}

enum Route: Hashable {
    case newParticipant
    case participants
    case researcherInfo
}

#Preview {
    NavigationStack {
        ResearcherHomeView()
            .environmentObject(AppState())
    }
}


