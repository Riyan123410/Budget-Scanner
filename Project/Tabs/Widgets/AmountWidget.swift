//
//  AmountWidget.swift
//  Project
//
//  Created by Student on 2026-05-01.
//

import SwiftUI
import SwiftData

struct AmountWidget: View {
    
    @Query(sort: \BudgetCategory.name) private var budgetCategories: [BudgetCategory]
    
    @Binding public var draft: ReceiptDraft
    @Binding public var item: ReceiptItemDraft
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            
            HStack {
                Text("$")
                
                TextField("Amount", value: $item.amount, format: .number.precision(.fractionLength(1)))
                    .keyboardType(.decimalPad)
                
                Spacer()
                
                // only show delete if more than 1 item
                if draft.items.count != 1 {
                    Button {
                        draft.items.removeAll(where: { $0.id == item.id })
                    } label: {
                        Image(systemName: "trash")
                            .foregroundStyle(Color("DangerColor"))
                    }
                }
            }
            
            HStack {
                Text("Category:")
                    .padding(.vertical)
                
                Spacer()
                
                // budget category
                Picker("Budget Category", selection: $item.budgetCategoryId) {
                    
                    Text("Other")
                        .tag(nil as UUID?)
                    
                    // show all budget categories
                    ForEach(budgetCategories) { budgetCategory in
                        Text(budgetCategory.name)
                            .tag(budgetCategory.id as UUID?)
                    }
                }
                .pickerBackground()
                .onChange(of: item.budgetCategoryId) {
                    // unwarp
                    if let budgetCategoryId = item.budgetCategoryId {
                        
                        if let selectedCategory = budgetCategories.first(where: { $0.id == budgetCategoryId }) {
                            item.category = selectedCategory.craCategory
                        }
                        
                    } else {
                        item.category = Categories.other.rawValue
                    }
                }
            }
            
            HStack {
                Text("CRA Category:")
                
                Spacer()
                
                // automatically selected cra category
                Text(item.category)
                    .foregroundStyle(.secondary)
            }
            
            
        }
    }
}

#Preview {
    AmountWidget(draft: .constant(ReceiptDraft(merchant: "test", date: .now,
                items: [
                    ReceiptItemDraft(
                        amount: 12.5,
                        category: "Meals and Entertainment",
                        budgetCategoryId: nil
                    )
                ],
                reportID: nil,
                isBusiness: false,
                isReimbursable: false,
                image: nil
            )
        ),
        item: .constant(
            ReceiptItemDraft(
                amount: 12.5,
                category: "Meals and Entertainment",
                budgetCategoryId: nil
            )
        )
    )
    .padding()
}

