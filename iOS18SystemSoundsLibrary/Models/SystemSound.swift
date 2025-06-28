//
//  SystemSound.swift
//  iOS18SystemSoundsLibrary
//
//  Created by Agustin Larrubia on 28/06/2025.
//

import Foundation

struct SystemSound: Identifiable, Codable {
    var id: Int
    var fileName: String
    var category: String

    var displayName: String {
        if fileName.isEmpty {
            return "ID \(id)"
        }
        return fileName.replacingOccurrences(of: ".caf", with: "")
    }

    static let allSounds: [SystemSound] = {
        guard let url = Bundle.main.url(forResource: "system_sounds", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let sounds = try? JSONDecoder().decode([SystemSound].self, from: data) else {
            print("⚠️ No se pudo cargar system_sounds.json")
            return []
        }
        return sounds
    }()
}

