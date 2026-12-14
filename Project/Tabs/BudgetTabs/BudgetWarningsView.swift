//
//  BudgetWarnings.swift
//  Project
//
//  Created by Student on 2026-06-04.
//

import SwiftUI
import SwiftData

struct BudgetWarningsView: View {
    
    @Query(sort: \BudgetCategory.name) private var budgetCategories: [BudgetCategory]
    @Query(sort: \Receipt.date, order: .reverse) private var receipts: [Receipt]
    @Environment(\.modelContext) private var context
    
    @Binding public var warningCuttoff: Double
    
    var body: some View {
        VStack (alignment: .leading) {
            Text("Budget Warnings").padding(K.Padding.horizontalTabPadding)
            VStack(spacing: 0) {
                
                let warningCategories = getWarningCategories(budgetCategories: budgetCategories, receipts: receipts, warningCutoff: warningCuttoff)
                
                ForEach(warningCategories) { category in
                    // index
                    let i = budgetCategories.firstIndex(where: { $0.id == category.id })!
                    // spent
                    let spent = getTotalByBudgetCategory(targetCategoryId: category.id, receipts: receipts)
                    
                    BudgetWarningsWidget(budgetCategory: category, spent: spent)
                        .padding(.vertical, 10)
                    
                    if i < budgetCategories.count - 1 {
                        Divider()
                            .padding(.horizontal, K.Padding.horizontalTabPadding)
                    }
                    
                }
                if warningCategories.count == 0 {
                    HStack {
                        Text("No Budget Warnings")
                            .padding()
                        Spacer()
                    }
                    .background(Color(.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                }
            }
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(.horizontal, K.Padding.horizontalTabPadding)
        }
    }
}

#Preview {
    BudgetWarningsView(warningCuttoff: .constant(10))
}
