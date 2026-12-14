//
//  Drafts.swift
//  Project
//
//  Created by Student on 2026-05-01.
//

import SwiftUI

// draft models so you dont need to confirm changes
// cant just use the regualr class since i dont want to maek extra data models

struct ReceiptDraft {
    var merchant: String
    var date: Date
    var items: [ReceiptItemDraft]
    var reportID: UUID?
    var isBusiness: Bool
    var isReimbursable: Bool
    var image: Data?
}


// item draft just so its easier to loop through
// identifiable with uuid because for loop go brr
struct ReceiptItemDraft: Identifiable {
    let id = UUID()
    var amount: Float
    var category: String
    var budgetCategoryId: UUID?
}

struct ReportDraft {
    var name: String
    var color: Color
}
