//
//  ExpenseItem.swift
//  Project
//
//  Created by Student on 2026-04-15.
//

import SwiftUI
import SwiftData

struct ExpenseItem: View {
    
    @State public var receipt: Receipt
    @Query private var reports: [Report]
    
    var body: some View {
        // each item in the expense list
        VStack(alignment: .leading) {
            HStack {
                // category name
                Text(receipt.category.count == 1 ? receipt.category.first ?? "None" : "Itemized")
                    .font(.headline)
                    .padding(.trailing, K.Padding.horizontalTabPadding)
                
                Spacer()
                // the report
                if let report = receipt.report(from: reports) {
                    Text(report.name)
                        .padding(5)
                        .padding(.horizontal, 5)
                        .background(Color(hex: report.colorHex))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                }
            }
            .padding(.vertical, 5)
            
            // date
            Text(receipt.date.formatted(date: .numeric, time: .omitted))
                .font(.caption2)
            
            HStack {
                Text(receipt.merchant)
                Spacer()
                // total price found this reduce thingy
                Text("$" + String(receipt.amount.reduce(0, +)))
            }
            .padding(.vertical, 5)
        }
        
    }
}

#Preview {
    ExpenseItem(
        receipt: Receipt(merchant: "bob", date: .now, amount: [1,2], category: ["cat"], budgetCategoryId: [nil], isBusiness: false, isReimbursable: false)
    )
}
