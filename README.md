# child-lead-app
iPad application used to study leadership in children. Swift app, compiled with Xcode.

## ChildLead iPad App

SwiftUI iPad app to run child leadership perception studies.

### Run locally

- Open `ios/ChildLead/ChildLead.xcodeproj` in Xcode.
- Select the `ChildLead` scheme and an iPad simulator.
- Run (Cmd+R).

### Build policy

- This project is built and run from Xcode only. Do not build, run, or archive it via Terminal commands. The researcher will compile and run from Xcode each time.

### Current features

- Researcher home with navigation:
  - New Participant: enter participant ID and optional age.
  - Participants: view and delete saved participants.
- Lightweight local persistence using `UserDefaults` (temporary; upgrade to SwiftData/Core Data later).

### Project layout (iOS)

- `ios/ChildLead/ChildLead/`
  - `ChildLeadApp.swift`: app entry point.
  - `ContentView.swift`: root navigation stack.
  - `ResearcherHomeView.swift`: home menu.
  - `NewParticipantView.swift`: form to create a participant.
  - `ParticipantsListView.swift`: list of participants.
  - `AppState.swift`: app state and simple persistence.
  - `Assets.xcassets`: app images/colors.

### Roadmap

- Add researcher passcode gate to access participant data.
- Add “Start Story” flow for participants with simple animations.
- Replace `UserDefaults` with SwiftData (iPadOS 17+) or Core Data (if supporting iPadOS 16).
- Export anonymized results as CSV/JSON.
- Accessibility and large text support.
