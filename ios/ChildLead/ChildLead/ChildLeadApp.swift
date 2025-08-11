//
//  ChildLeadApp.swift
//  ChildLead
//
//  Created by Erika Acton on 8/11/25.
//

import SwiftUI

@main
struct ChildLeadApp: App {
    @StateObject private var appState = AppState()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
    }
}
