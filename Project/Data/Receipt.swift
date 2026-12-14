//
//  Receipt.swift
//  Project
//
//  Created by Student on 2026-04-13.
//

import SwiftData
import SwiftUI

@Model
class Receipt {
    var id: UUID = UUID()
    var merchant: String
    var date: Date
    var amount: [Float]
    var category: [String]
    var budgetCategoryId: [UUID?]
    var reportID: UUID?
    var isBusiness: Bool
    var isReimbursable: Bool
    @Attribute(.externalStorage) var image: Data?
    
    init(merchant: String, date: Date, amount: [Float], category: [String], budgetCategoryId: [UUID?], reportID: UUID? = nil, isBusiness: Bool, isReimbursable: Bool, image: Data? = nil) {
        self.date = date
        self.amount = amount
        self.category = category
        self.budgetCategoryId = budgetCategoryId
        self.reportID = reportID
        self.isBusiness = isBusiness
        self.isReimbursable = isReimbursable
        self.image = image
        self.merchant = merchant
    }
}
