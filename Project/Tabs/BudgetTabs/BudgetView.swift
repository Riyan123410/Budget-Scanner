//
//  BudgetView.swift
//  Project
//
//  Created by Student on 2026-05-22.
//

import SwiftUI
import SwiftData

struct BudgetView: View {
    
    @Environment(\.modelContext) private var context
    
    @Binding public var warningCuttoff: Double
    
    var body: some View {
        VStack {
//            Button {
//                
//                let samples: [(String, Categories, Int)] = [
//                    
//                    // food
//                    ("Groceries", .meals, 0),
//                    ("Restaurants", .meals, 1),
//                    ("Snacks", .meals, 1),
//                    // entertainment
//                    ("Streaming Services", .meals, 1),
//                    ("Movies", .meals, 2),
//                    ("Hobbies", .meals, 2),
//
//                    // transportation
//                    ("Gas", .vehicle, 1),
//                    ("Parking", .vehicle, 1),
//                    ("Car Maintenance", .vehicle, 2),
//
//                    // travel
//                    ("Flights", .travel, 2),
//                    ("Hotels", .travel, 2),
//                    ("Vacation", .travel, 2),
//
//                    // home
//                    ("Rent", .rent, 0),
//                    ("Furniture", .rent, 2),
//                    ("Home Repairs", .rent, 2),
//
//                    // utilities
//                    ("Internet", .utilities, 1),
//                    ("Phone Bill", .utilities, 1),
//                    ("Hydro & Electricity", .utilities, 1),
//
//                    // insurance
//                    ("Car Insurance", .insurance, 1),
//                    ("Home Insurance", .insurance, 1),
//                    ("Health Insurance", .insurance, 2),
//                ]
//                // make budget categories
//                try? context.delete(model: BudgetCategory.self)
//                for sample in samples {
//                    
//                    let category = BudgetCategory(
//                        name: sample.0,
//                        craCategory: sample.1.rawValue, amount: 50,
//                        budgetTab: sample.2
//                    )
//                    
//                    context.insert(category)
//                }
//                
//                do {
//                    try context.save()
//                } catch {
//                    print("Failed to save sample categories: \(error)")
//                }
//                
//            } label: {
//                Text("- DEBUG -")
//            }
            TabView () {
                Tab("Fixed", systemImage: "house.fill") {
                    BudgetSectionView(budgetTab: 0, title: "Fixed Expenses")
                }
                Tab("Monthly", systemImage: "calendar") {
                    BudgetSectionView(budgetTab: 1, title: "Monthly Expenses")
                }
                Tab("Non-Monthly", systemImage: "shuffle.circle.fill") {
                    BudgetSectionView(budgetTab: 2, title: "Non-Monthly Expenses")
                }
                Tab("Summary", systemImage: "text.line.3.summary") {
                    Summary(warningCuttoff: $warningCuttoff)
                }
            }
            .tabViewStyle(.automatic)
        }
    }
}

#Preview {
    BudgetView(warningCuttoff: .constant(10))
}


struct Summary: View {
    
    @Binding public var warningCuttoff: Double
    
    var body: some View {
        VStack {
            BudgetWarningsView(warningCuttoff: $warningCuttoff)
            Spacer()
        }
        .background(Color(.systemGroupedBackground))
    }
}
