import Foundation

// Basic participant model and in-app state with lightweight persistence.
struct Participant: Identifiable, Codable, Equatable {
    let id: String
    var age: Int?
}

final class AppState: ObservableObject {
    @Published private(set) var participants: [Participant] = []

    private let storageKey = "participants.v1"

    init() {
        load()
    }

    func addParticipant(_ participant: Participant) {
        guard participants.contains(where: { $0.id == participant.id }) == false else { return }
        participants.append(participant)
        save()
    }

    func deleteParticipants(at offsets: IndexSet) {
        participants.remove(atOffsets: offsets)
        save()
    }

    private func save() {
        do {
            let data = try JSONEncoder().encode(participants)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            // For now we silently ignore; replace with proper logging later.
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        if let decoded = try? JSONDecoder().decode([Participant].self, from: data) {
            participants = decoded
        }
    }
}


