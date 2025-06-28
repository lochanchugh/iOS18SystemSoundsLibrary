//
//  SoundRowView.swift
//  iOS18SystemSoundsLibrary
//
//  Created by Agustin Larrubia on 28/06/2025.
//

import SwiftUI
import AudioToolbox

struct SoundRowView: View {
    
    let sound: SystemSound
    
    @State private var copied: Bool = false

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(sound.fileName)
                    .font(.headline)
                Text("ID: \(sound.id) • \(sound.category)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Button {
                AudioServicesPlaySystemSound(SystemSoundID(sound.id))
            } label: {
                Image(systemName: "play.circle.fill")
                    .foregroundColor(.blue)
                    .font(.title2)
            }
            .buttonStyle(.plain)
            .contentShape(Rectangle())

            Button {
                UIPasteboard.general.string = "AudioServicesPlaySystemSound(\(sound.id))"
                copied = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    copied = false
                }
            } label: {
                Image(systemName: copied ? "checkmark.circle.fill" : "doc.on.doc")
                    .font(.title2)
                    .foregroundColor(copied ? .green : .accentColor)
                    .animation(.easeOut(duration: 0.2), value: copied)
            }
        }
        .padding(.vertical, 4)
    }
}
