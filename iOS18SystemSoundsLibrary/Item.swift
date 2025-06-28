//
//  Item.swift
//  iOS18SystemSoundsLibrary
//
//  Created by Agustin Larrubia on 28/06/2025.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
