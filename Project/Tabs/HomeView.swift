//
//  Home.swift
//  Project
//
//  Created by Student on 2026-03-02.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    
    @State private var selectedImage: UIImage?
    @State private var showEditReceipt: Bool = false
    @State private var showScanningReceipt: Bool = false
    
    @State private var currentReceipt: Receipt = .makeReceipt()
    
    @Query(sort: \BudgetCategory.name) private var budgetCategories: [BudgetCategory]
    @Query(sort: \Receipt.date, order: .reverse) private var receipts: [Receipt]
    @Environment(\.modelContext) private var context
    
    @Binding public var warningCuttoff: Double
    
    var body: some View {
        NavigationStack {
            
            ScrollView {
                
                VStack (alignment: .leading) {
                    
                    Text("Spending").padding(K.Padding.horizontalTabPadding)
                    HStack {
                        Spacer()
                        PiChartView(minDate: .distantPast, maxDate: .distantFuture, includedReports: [], includedCategories: [], usingDateConstraint: false, showLegend: false)
                        Spacer()
                    }
                    
                    
                    Text("Add Expense").padding(K.Padding.horizontalTabPadding)
                    // the expense widget on the top
                    AddExpenseWidget(selectedImage: $selectedImage, showEditReceipt: $showEditReceipt, showScanningReceipt: $showScanningReceipt, showAddExpense: .constant(false))
                    
                    BudgetWarningsView(warningCuttoff: $warningCuttoff)
                    
                    Spacer()
                }
                // go to edit receipt view when the manual is pressed
                .navigationDestination(isPresented: $showEditReceipt) {
                    EditReceiptView(receipt: currentReceipt, previewImage: selectedImage)
                }
                .navigationDestination(isPresented: $showScanningReceipt) {
                    ScanningView(receiptImage: selectedImage ?? UIImage(systemName: "bell")!, scannedReceipt: $currentReceipt, showEditReceipt: $showEditReceipt)
                }
                .onChange(of: showEditReceipt) {
                    if !showEditReceipt {
                        currentReceipt = .makeReceipt()
                    }
                }
                
                
            }
        }
        
    }
}

#Preview {
    HomeView(warningCuttoff: .constant(10))
}
