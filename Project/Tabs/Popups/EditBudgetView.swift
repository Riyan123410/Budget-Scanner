//
//  EditBudgetView.swift
//  Project
//
//  Created by Student on 2026-05-24.
//
//
//  EditBudgetView.swift
//  Project
//
//  Created by Student on 2026-05-24.
//

import SwiftUI
import SwiftData

// draft
struct BudgetCategoryDraft {
    var name: String
    var amount: Float
    var craCategory: Categories
    var budgetTab: Int
}

struct EditBudgetView: View {
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \BudgetCategory.name) private var budgetCategories: [BudgetCategory]
    
    private var budgetCategory: BudgetCategory
    
    // draft
    @State private var draft: BudgetCategoryDraft
    
    // set all the draft stuff
    init(budgetCategory: BudgetCategory) {
        self.budgetCategory = budgetCategory
        
        _draft = State(initialValue: BudgetCategoryDraft(
            name: budgetCategory.name,
            amount: budgetCategory.amount,
            craCategory: Categories(rawValue: budgetCategory.craCategory) ?? .other,
            budgetTab: budgetCategory.budgetTab
        ))
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Text("Budget Category")
                .padding()
                .padding(.top, 50)
            
            // edit category fields
            VStack(alignment: .leading, spacing: 12) {
                
                TextField("Budget Category Name", text: $draft.name)
                    .textFieldStyle(.roundedBorder)
                
                HStack {
                    Text("Limit: $")
                    TextField("Amount", value: $draft.amount, format: .number.precision(.fractionLength(1)))
                        .keyboardType(.decimalPad)
                }
                
                HStack {
                    Text("CRA Category: ")
                    Picker("CRA Category", selection: $draft.craCategory) {
                        ForEach(Categories.allCases) { category in
                            Text(category.rawValue)
                                .tag(category)
                        }
                    }
                    .pickerBackground()
                }
                    
                
                Spacer()
                
                HStack {
                    Spacer()
                    
                    // delete
                    Button {
                        context.delete(budgetCategory)
                        dismiss()
                    } label: {
                        Circle()
                            .fill(Color(.systemGroupedBackground))
                            .frame(width: 50)
                            .overlay(
                                Image(systemName: "trash")
                            )
                    }
                    .tint(Color("DangerColor"))
                    
                    Spacer()
                    
                    // save category changes
                    Button("Confirm") {
                        
                        let trimmedName = draft.name.trimmingCharacters(in: .whitespacesAndNewlines)
                        
                        if trimmedName.isEmpty {
                            return
                        }
                        
                        // update original object properties
                        budgetCategory.name = trimmedName
                        budgetCategory.craCategory = draft.craCategory.rawValue
                        budgetCategory.amount = draft.amount
                        budgetCategory.budgetTab = draft.budgetTab
                        
                        context.insert(budgetCategory)
                        
                        do {
                            try context.save()
                        } catch {
                            print("Failed to save category: \(error)")
                        }
                        
                        dismiss()
                        
                    }
                    .padding(.horizontal, 30)
                    .padding(.vertical)
                    .background(Color(.systemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 25))
                    .padding(.horizontal, K.Padding.horizontalTabPadding)
                    
                    Spacer()

                }
            }
            .padding(.horizontal, K.Padding.horizontalTabPadding)
            
        }
    }
}

#Preview {
    EditBudgetView(budgetCategory: BudgetCategory( name: "groceries", craCategory: Categories.other.rawValue, amount: 250.0, budgetTab: 0))
}
