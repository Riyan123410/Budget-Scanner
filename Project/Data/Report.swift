//
//  Report.swift
//  Project
//
//  Created by Student on 2026-04-30.
//

import SwiftData
import SwiftUI

@Model
class Report {
    var id: UUID = UUID()
    var name: String
    var colorHex: String
    
    init(name: String, colorHex: String) {
        self.name = name
        self.colorHex = colorHex
    }
}
