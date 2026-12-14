//
//  Fixed.swift
//  Project
//
//  Created by Student on 2026-05-23.
//

import SwiftUI
import SwiftData

struct BudgetSectionView: View {
    
    @Query(sort: \BudgetCategory.name) private var budgetCategories: [BudgetCategory]
    @Query private var receipts: [Receipt]
    
    @State private var selectedBudget: BudgetCategory?
    
    var budgetTab: Int
    var title: String
    
    var body: some View {
        NavigationStack {
            
            VStack(alignment: .leading) {
                // titel
                Text(title)
                    .padding(K.Padding.horizontalTabPadding)
                
                ScrollView {
                    // list of each budgegt
                    let filteredBudgetItems = getBudgetBySection(section: budgetTab, budgetCategories: budgetCategories)
                    VStack {
                        ForEach(filteredBudgetItems) { budget in
                            
                            let i = filteredBudgetItems.firstIndex(where: { $0.id == budget.id })!
                            
                            Button(action: {
                                selectedBudget = budget
                            }, label: {
                                HStack {
                                    BudgetItemWidget(budget: budget, filteredBudgetItemsCount: filteredBudgetItems.count)
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundStyle(.tertiary)
                                }
                                .padding(.horizontal, K.Padding.horizontalTabPadding)
                                .padding(.vertical, K.Padding.verticalListPadding)
                            })
                            .tint(.primary)

                            // divider
                            if i < filteredBudgetItems.count - 1 {
                                Divider()
                                    .padding(.horizontal, K.Padding.horizontalTabPadding)
                            }
                        }
                        if filteredBudgetItems.count != 0 {
                            Divider()
                                .padding(.horizontal, K.Padding.horizontalTabPadding)
                        }
                        
                        HStack {
                            
                            Text(title + " Total")
                                .padding(.horizontal, K.Padding.horizontalTabPadding)
                            Spacer()
                            Text(
                                "$" +
                                String(getTotalByBudgetSection(section: budgetTab, filteredBudgetCateogries: filteredBudgetItems, receipt: receipts))
                            )
                            .padding(.horizontal, K.Padding.horizontalTabPadding)

                        }
                        .padding(.vertical, 25)
                        .padding(.horizontal, K.Padding.horizontalTabPadding)
                        .padding(.bottom, 5)
                        
                        Button {
                            selectedBudget = .makeBudgetCategory(budgetTab: budgetTab)
                        } label: {
                            HStack {
                                Spacer()
                                Image(systemName: "plus.circle.fill")
                                Text("Add Budget")
                                Spacer()
                            }
                            .padding(10)
                            .shadow(color: Color(.systemGroupedBackground), radius: 10)
                        }
                        
                        
                    }
                    .backgroundBlockModifier()
                    
                    Spacer()
                    
                }
            }
            
            .sheet(item: $selectedBudget) { budget in
                EditBudgetView(budgetCategory: budget)
                    .presentationDetents([.fraction(0.35)]) // sheet size
            }
            .background(Color(.systemGroupedBackground))
        }
        
    }
    
    func getBudgetBySection(section: Int, budgetCategories: [BudgetCategory]) -> [BudgetCategory] {
        
        var finalCategories: [BudgetCategory] = []
        
        for category in budgetCategories {
            if section == category.budgetTab {
                finalCategories.append(category)
            }
        }
    //    return [
    //        BudgetCategory(name: "Resturants", craCategory: "Food and Entertainment", amount: 50, budgetTab: 0),
    //        BudgetCategory(name: "Resturants", craCategory: "Food and Entertainment", amount: 50, budgetTab: 0)
    //    ]
        return finalCategories
    }
    
    func getTotalByBudgetSection(section: Int, filteredBudgetCateogries: [BudgetCategory], receipt: [Receipt]) -> Float {
        var total: Float = 0
        for budgetCategory in filteredBudgetCateogries {
            total += getTotalByBudgetCategory(targetCategoryId: budgetCategory.id, receipts: receipts)
        }
        return total
    }
}


#Preview {
    BudgetSectionView(budgetTab: 0, title: "Fixed Expenses")
}
