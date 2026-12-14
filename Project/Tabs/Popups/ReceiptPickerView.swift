//
//  ReceiptPickerView.swift
//  Project
//
//  Created by Student on 2026-05-01.
//

import SwiftUI
import SwiftData

struct ReceiptPickerView: View {
    
    public var report: Report
    
    @Query(sort: \Receipt.date, order: .reverse) private var receipts: [Receipt]
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedReceipts: Set<UUID> = []
    
    var body: some View {
        
        VStack {
            
            // get receipts
            let availableReceipts: [Receipt] = getReceiptList(report: report)
            if !availableReceipts.isEmpty {
                List(availableReceipts, id: \.id, selection: $selectedReceipts) { receipt in
                    ExpenseItem(receipt: receipt)
                }
                .environment(\.editMode, .constant(.active)) // the multi select thing
            } else {
                // hstack so everything turns gray
                HStack {
                    Spacer()
                    Text("No receipts to add")
                        .padding(.vertical, K.Padding.verticalWidgetPadding)
                    Spacer()
                }
            }
            
            Spacer()
            
            // confirm
            Button(action: {
                addReceiptsToReport()
                dismiss()
            }, label: {
                Text("Confirm")
                    .padding(.horizontal, 30)
            })
            .backgroundBlockModifier()
        }
        .background(Color(.systemGroupedBackground))
    }
    
    // add receipt
    func addReceiptsToReport() {
        for receipt in receipts {
            if selectedReceipts.contains(receipt.id) {
                receipt.reportID = report.id
            }
        }
        
        try? context.save()
    }
    
    // get receipts not in report
    func getReceiptList(report: Report) -> [Receipt] {
        return receipts.filter { $0.reportID != report.id }
    }
}
#Preview {
    ReceiptPickerView(report: .makeReport())
}
