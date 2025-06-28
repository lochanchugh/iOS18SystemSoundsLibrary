//
//  ContentView.swift
//  iOS18SystemSoundsLibrary
//
//  Created by Agustin Larrubia on 28/06/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var searchText = ""

    var filteredSounds: [SystemSound] {
        if searchText.isEmpty {
            return SystemSound.allSounds
        } else {
            return SystemSound.allSounds.filter {
                $0.fileName.localizedCaseInsensitiveContains(searchText) ||
                $0.category.localizedCaseInsensitiveContains(searchText) ||
                "\($0.id)".contains(searchText)
            }
        }
    }

    var body: some View {
        NavigationStack {
            List(filteredSounds) { sound in
                SoundRowView(sound: sound)
            }
            .navigationTitle("iOS System Sounds")
            .searchable(text: $searchText)
        }
    }
}


#Preview {
    ContentView()
}
