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
    var amount: Float
    var budgetTab: Int

    init(name: String, craCategory: String, amount: Float, budgetTab: Int) {
        self.id = UUID()
        self.name = name
        self.craCategory = craCategory
        self.amount = amount
        self.budgetTab = budgetTab
    }
}

// cra categories
enum Categories: String, Codable, CaseIterable {
    case other = "Other"
    case meals = "Meals and Entertainment"
    case vehicle = "Vehicle Expenses"
    case travel = "Travel"
    case officeSupplies = "Office Supplies"
    case advertising = "Advertising and Marketing"
    case rent = "Rent or Lease"
    case utilities = "Utilities"
    case insurance = "Insurance"
}

extension Categories: Identifiable {
    var id: String { self.rawValue }
}
