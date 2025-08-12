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

### Xcode basics (step‑by‑step)

1. Open Xcode → File → Open → select `ios/ChildLead/ChildLead.xcodeproj`.
2. In the top toolbar, ensure the scheme is `ChildLead` and pick an iPad simulator (e.g., iPad Pro 11‑inch).
3. Run with Cmd+R. Stop with Cmd+.`
4. Project navigator (left sidebar): open files under `ChildLead`.
5. To change app icon/colors: open `Assets.xcassets`. Add images with the + button; name them clearly (e.g., `story/intro_bg`).
6. To edit screens/UI: open Swift files in `ChildLead` (e.g., `ResearcherHomeView.swift`).
7. Saving is automatic; build again with Cmd+R to see changes in the simulator.

### Adding images (storybook artwork)

- Prepare one background image per story page (PNG/JPEG, 4:3 aspect; 2732×2048 px recommended for iPad).
- In Xcode, select `Assets.xcassets` → + → New Image Set → drag your image into 2x/3x as available. Name it like `story/intro_bg`.
- Overlays (optional) should be transparent PNGs in their own image sets (e.g., `characters/alex_idle`).
- Keep names stable; the code will reference only the names, not file paths.

### Minimal story JSON (for later wiring)

When ready, we’ll add a simple JSON file in the app bundle to define the story pages and choices so we can iterate without code changes.

Example structure (no need to add yet):

```json
{
  "startPageId": "intro",
  "pages": [
    { "id": "intro", "backgroundImage": "story/intro_bg",
      "narration": "Welcome to the village...",
      "choices": [{ "title": "Next", "next": "meet_alex" }] },
    { "id": "meet_alex", "backgroundImage": "story/meet_alex_bg",
      "narration": "This is Alex.",
      "choices": [{ "title": "Meet Bailey", "next": "meet_bailey" }] },
    { "id": "meet_bailey", "backgroundImage": "story/meet_bailey_bg",
      "narration": "This is Bailey.",
      "choices": [{ "title": "Choose leader", "next": "leader_choice" }] },
    { "id": "leader_choice", "backgroundImage": "story/choice_bg",
      "narration": "Who should lead?",
      "choices": [
        { "title": "Alex", "next": "end_alex" },
        { "title": "Bailey", "next": "end_bailey" }
      ] },
    { "id": "end_alex", "backgroundImage": "story/end_bg", "narration": "You chose Alex!" },
    { "id": "end_bailey", "backgroundImage": "story/end_bg", "narration": "You chose Bailey!" }
  ]
}
```

### Day‑to‑day workflow

1. Open the project in Xcode and run on an iPad simulator.
2. Make small, focused edits to existing files (prefer not to create new files unless necessary).
3. If adding assets, place them in `Assets.xcassets` with clear names.
4. Commit changes with a short message that explains the edit.

### Collaboration principles (for humans and AI helpers)

- Build/run from Xcode only; keep Terminal usage minimal for this project.
- Favor editing existing files over adding new ones; reduce clutter.
- Ask/plan before large changes. Implement in small steps; verify with a build after each step.
- Keep UI simple and readable; use SwiftUI and system components first.
- Avoid adding third‑party dependencies without discussion.
- Document assumptions in PRs/commits.

Guidance for AI assistants is captured in project rules (see `.cursor/rules`). Cursor rules reference: [Cursor Rules docs](https://docs.cursor.com/en/context/rules).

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
