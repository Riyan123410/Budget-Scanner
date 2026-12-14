//
//  BudgetItemWidget.swift
//  Project
//
//  Created by Student on 2026-05-24.
//

import SwiftUI
import SwiftData

struct BudgetItemWidget: View {
    
    @Query(sort: \Receipt.date, order: .reverse) private var receipts: [Receipt]
    
    var budget: BudgetCategory
    var filteredBudgetItemsCount: Int
    
    var body: some View {
        HStack {
            
            Text(budget.name)
                .padding(.horizontal, K.Padding.horizontalTabPadding)
            Spacer()
            Text(
                "$" +
                String( getTotalByBudgetCategory(targetCategoryId: budget.id, receipts: receipts) ) +
                " / $" +
                String(budget.amount)
            )
            .padding(.horizontal, K.Padding.horizontalTabPadding)

        }
        .padding(.vertical, K.Padding.horizontalTabPadding)
        .padding(.bottom, 5)
    }
}

#Preview {
    BudgetItemWidget(budget: BudgetCategory(name: "test", craCategory: Categories.other.rawValue, amount: 50, budgetTab: 0), filteredBudgetItemsCount: 2)
}
