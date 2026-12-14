//
//  ReportItem.swift
//  Project
//
//  Created by Student on 2026-04-30.
//

import SwiftUI
import SwiftData

struct ReportItem: View {
    
    public var report: Report
    @Query private var receipts: [Receipt]
    
    var body: some View {
        VStack {
            HStack {
                Text(report.name)
                    .padding(.vertical, 5)
                Spacer()
                RoundedRectangle(cornerRadius: 20)
                    .foregroundStyle(Color(hex: report.colorHex))
                    .frame(width: 100)
            }
            .padding(.vertical, 5)
            
            HStack {
                Text(reportDateRangeString(report: report))
                Spacer()
                Text("$" + String(reportTotal(report: report)))
            }
            .padding(.vertical, 5)
        }
    }
    
    // get date range
    func reportDateRangeString(report: Report) -> String {
        // filter out receipts that arent in this report
        let filtered = receipts.filter { $0.reportID == report.id }
        // map a list of only dates
        let dates = filtered.map { $0.date }

        // unwrap the dates if cant just return no dates
        if let minDate = dates.min(), let maxDate = dates.max() {
            return "\(minDate.formatted(date: .numeric, time: .omitted)) - \(maxDate.formatted(date: .numeric, time: .omitted))"
        } else {
            return "No dates"
        }
    }
    // total
    func reportTotal(report: Report) -> Float {
        // filter out receipts not int his report
        let filtered = receipts.filter { $0.reportID == report.id }
        
        // recuce adds all the values and use partial to add lists in a lists receipts: [ [r]  [r] ]
        return filtered.reduce(0) { partial, receipt in
            partial + receipt.amount.reduce(0, +)
        }
    }
}

#Preview {
    ReportItem(report: Report(name: "Test", colorHex: "#FFFFFF"))
}
