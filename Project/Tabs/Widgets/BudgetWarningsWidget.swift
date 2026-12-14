//
//  BudgetWarningsWidget.swift
//  Project
//
//  Created by Student on 2026-06-03.
//

import SwiftUI

struct BudgetWarningsWidget: View {
    
    var budgetCategory: BudgetCategory
    var spent: Float
        
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(budgetCategory.name).padding(.vertical, 5)
                Text(
                    "$" + String(spent) + " / $" + String(budgetCategory.amount)
                )
                .font(.caption)
                .foregroundStyle(.secondary)
            }
            Spacer()
            Text(budgetCategory.amount < spent ? "Exceeded" : "Almost Exceeded")
                .foregroundStyle(budgetCategory.amount < spent ? Color("DangerColor") : .orange)
//                .foregroundStyle(.red)
                .fontWeight(.semibold)
        }
        .padding(.horizontal, K.Padding.horizontalTabPadding)
        .padding(.vertical, K.Padding.verticalListPadding)
        
    }
}

#Preview {
    BudgetWarningsWidget(budgetCategory: BudgetCategory(name: "house", craCategory: Categories.other.rawValue, amount: 11, budgetTab: 0), spent: 12)
}
