//
//  ContentView.swift
//  ChildLead
//
//  Created by Erika Acton on 8/11/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var appState: AppState
    var body: some View {
        NavigationStack {
            ResearcherHomeView()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState())
}
