//
//  BudgetCategory.swift
//  Project
//
//  Created by Student on 2026-05-23.
//

import SwiftUI
import SwiftData

// bugdeting beehehehehehahhshadiuasgdynsa gdiluasdbksudisladaishdis im odne iwth this
@Model
class BudgetCategory {
    var id: UUID
    var name: String
    var craCategory: String

    init(name: String, craCategory: String) {
        self.id = UUID()
        self.name = name
        self.craCategory = craCategory
    }
}
