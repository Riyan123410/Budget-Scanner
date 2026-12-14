//
//  ExpensesView.swift
//  Project
//
//  Created by Student on 2026-03-05.
//

import SwiftUI
import SwiftData

struct ExpensesView: View {
    
    // selected tab
    @Binding public var selectedTab: SideMenuOptionModel
    
    // selected image
    @State private var selectedImage: UIImage?
    // show tabs
    @State private var showEditReceipt: Bool = false
    @State private var showAddExpense: Bool = false
    
    @State private var showScanningReceipt: Bool = false
    
    @Query(sort: \Receipt.date, order: .reverse) private var receipts: [Receipt]
    @Query(sort: \Report.name) private var reports: [Report]
    @Environment(\.modelContext) private var context // how to access the model
    
    // select item in list
    @State private var expenseSelection: UUID?
        
    // FILTERESSSS
    @State var minDate: Date = getDate(dateString: "2026-05-01")
    @State var maxDate: Date = getDate(dateString: "2026-05-31")
    @State var selectedCategories = Set<Categories>()
    @State var selectedReports = Set<String>()
    @State var dateConstraint: Bool = false
    
    // current receipt
    @State private var currentReceipt: Receipt = .makeReceipt()
    
    var body: some View {
    
        NavigationStack {
            ZStack {
                
                VStack () {
                    // filters
                    FilterWidget(minDate: $minDate, maxDate: $maxDate, selectedCategories: $selectedCategories, selectedReports: $selectedReports, dateConstraint: $dateConstraint)
                    
                    // turn all the receipts into a list
                    List(
                        filterReceipts(
                            minDate: dateConstraint ? minDate : Date.distantPast,
                            maxDate: dateConstraint ? maxDate : Date.distantFuture,
                            includedReports: Array(selectedReports),
                            includedCategories: selectedCategories.map { $0.rawValue },
                            receipts: receipts, reports: reports)
//                        [
//                         Receipt(merchant: "mercahnt", date: .now, amount: [0,5], category: ["", "aryan"], budgetCategoryId: [nil, nil], reportID: nil, isBusiness: false, isReimbursable: false, image: nil),
//                         Receipt(merchant: "mercahnt", date: .now, amount: [0,5], category: ["", "aryan"], budgetCategoryId: [nil, nil], reportID: nil, isBusiness: false, isReimbursable: false, image: nil)
//                        ]
                    ) { receipt in
                        NavigationLink {
                            EditReceiptView(receipt: receipt, previewImage: nil)
                        } label: {
                            ExpenseItem(receipt: receipt)
                        }
//                        .listRowBackground(Color.clear)
                    }
                    .scrollContentBackground(.hidden)
                    .background(Color(.systemGroupedBackground))
                    
                    Spacer()
                    
                    // debug remove everything button
//                    Button( action: {
//                        do {
//                            try context.delete(model: Receipt.self)
//                            try context.save()
//                            // do it twice cuz its not working idk
//                            try context.delete(model: Receipt.self)
//                            try context.save()
//                        } catch {
//                            print("Failed to clear all receipt data")
//                        }
//                    }, label: {
//                        Text("DEBUG - Delete everything\n Crashes preview :)")
//                    })
//                    .padding(.horizontal)
//                    .backgroundBlockModifier()
                }
                
                // add receipt button
                VStack {
                    Spacer()
                    AddReceiptButton(selectedImage: $selectedImage, showEditReceipt: $showEditReceipt, showAddExpense: $showAddExpense, showScanningReceipt: $showScanningReceipt)
                        .padding(35)
                }
                
                
            }
            
            // navigate to edit receipt
            .navigationDestination(isPresented: $showEditReceipt) {
                EditReceiptView(receipt: currentReceipt, previewImage: selectedImage)
            }
            
            // when tab changes hide the widget :
            .onChange(of: selectedTab) {
                showAddExpense = false
            }
            .onChange(of: showEditReceipt) { old, new in
                print("show edit receipt: \(old) -> \(new)")
                showAddExpense = false
                if !showEditReceipt {
                    currentReceipt = .makeReceipt()
                }
            }
//            .onTapGesture {
//                showAddExpense = false
//            }
//             scanning animation
            .navigationDestination(isPresented: $showScanningReceipt) {
                ScanningView(receiptImage: selectedImage ?? UIImage(systemName: "bell")!, scannedReceipt: $currentReceipt, showEditReceipt: $showEditReceipt)
            }
            
        }
        
    }
}



#Preview {
    ExpensesView(selectedTab: .constant(SideMenuOptionModel.expenses))
}
