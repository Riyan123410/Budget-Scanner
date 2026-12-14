//
//  BudgetView.swift
//  Project
//
//  Created by Student on 2026-05-22.
//

import SwiftUI
import SwiftData

struct BudgetView: View {
    var body: some View {
        TabView () {
            Tab("Fixed", systemImage: "house.fill") {
                FixedView()
            }
            Tab("Monthly", systemImage: "calendar") {
                Text("monthly")
            }
            Tab("Non-Monthly", systemImage: "shuffle.circle.fill") {
                Text("non monthly")
            }
        }
        .tabViewStyle(.automatic)
    }
}

#Preview {
    BudgetView()
}

struct BudgetItem: Identifiable {
    var id = UUID()
    var categoryId: UUID?
    var budget: Float
}

struct FixedView: View {
    
    var body: some View {
        
        let budgetItems = [
            BudgetItem(categoryId: nil, budget: 50),
        ]
        
        VStack(alignment: .leading) {

            Text("Fixed Expenses")
                .padding(.horizontal, K.Padding.horizontalTabPadding)
                .padding(.top, K.Padding.horizontalTabPadding)
                .padding(.bottom, -10)
            
            List(budgetItems) { budgetItem in
                BudgetItemWidget(budgetItem: budgetItem)
                
                Button (action: {
                    
                }, label: {
                    HStack {
                        Spacer()
                        Image(systemName: "plus.circle.fill")
                        Text("Add Item")
                        Spacer()
                    }
                    .shadow(color: Color(.systemGroupedBackground), radius: 5)
//                            .background(Color(.systemGray5))
//                            .clipShape(RoundedRectangle(cornerRadius: 50))
                })
            }
            
            
            Spacer()
        }
        
    }
    
}

