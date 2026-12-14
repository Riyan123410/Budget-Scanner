//
//  BusinessExpenses.swift
//  Project
//
//  Created by Student on 2026-05-19.
//

import SwiftUI
import SwiftData

struct BusinessExpensesView: View {
    
    @Query(sort: \Receipt.date, order: .reverse) private var receipts: [Receipt]
    
    // selected month/year
    @State private var selectedMonth: Int = Calendar.current.component(.month, from: Date())
    @State private var selectedYear: Int = Calendar.current.component(.year, from: Date())
    
    @State private var showExportPreview: Bool = false
    
    // years for picker
    let years = Array(1900...2100)
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                
                VStack {
                    
                    VStack(alignment: .trailing) {
                        //year
                        HStack {
                            Text("Year:")
                                .padding(.horizontal, K.Padding.horizontalTabPadding)
                            Spacer()
                            Picker("Year", selection: $selectedYear) {
                                ForEach(years, id: \.self) { year in
                                    Text(String(year))
                                        .tag(year)
                                }
                            }
                            .pickerBackground()
                            .padding(.horizontal, K.Padding.horizontalTabPadding)
                        }
                        // month
                        HStack() {
                            Text("Month:")
                                .padding(.horizontal, K.Padding.horizontalTabPadding)
                            Spacer()
                            Picker("Month", selection: $selectedMonth) {
                                ForEach(1...12, id: \.self) { month in
                                    Text(Calendar.current.monthSymbols[month - 1])
                                        .tag(month)
                                }
                            }
                            .pickerBackground()
                            .padding(.horizontal, K.Padding.horizontalTabPadding)
                        }
                        
                    }
                    .backgroundBlockModifier()
                    
                    // list of business expenses
                    List(filterReceipts()) { receipt in
                        
                        NavigationLink {
                            EditReceiptView(receipt: receipt, previewImage: nil)
                        } label: {
                            ExpenseItem(receipt: receipt)
                        }
                        
                    }
                    .scrollContentBackground(.hidden)
                    
                    Spacer()
                }
                
                
                // export report button
                VStack {
                    Spacer()
                    
                    Button {
                        showExportPreview = true
                    } label: {
                        HStack {
                            Spacer()
                            Image(systemName: "square.and.arrow.down")
                            //            .tint(.primary)
                                .font(.title)
                                .frame(width: 60, height: 60)
                                .background(Color(.secondarySystemGroupedBackground))
                            //            .background(.accent.opacity(0.75))
                                .clipShape(Circle())
                                .shadow(color: Color("HighlightColor"), radius: 5)
                            //                        HStack {
                            //                            Image(systemName: "square.and.arrow.up")
                            //                            Text("Export Report")
                            //                        }
                            //                        .font(.headline)
                            //                        .foregroundStyle(.white)
                            //                        .padding()
                            //                        .frame(maxWidth: .infinity)
                            //                        .background(.accent)
                            //                        .clipShape(RoundedRectangle(cornerRadius: .infinity))
                            //                        .shadow(radius: 5)
                        }
                    }
                    .padding(35)
                }
                
                
                
            }
            .background(Color(.systemGroupedBackground))
            
            // preview
            .sheet(isPresented: $showExportPreview) {
                ScrollView {
                    VStack {
                        Image("Report")
                            .resizable()
                            .scaledToFit()
                    }
                    .padding()
                    .padding(.vertical)
                    
                    Button(action: {
                        
                    }, label: {
                        HStack {
                            Image(systemName: "square.and.arrow.down")
                            Text("Export Report")
                        }
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.accent)
                        .clipShape(RoundedRectangle(cornerRadius: .infinity))
                        .shadow(radius: 5)
                    })
                    .padding()
                }
                
            }
            
            
        }
    }
    
    // filter receipts
    func filterReceipts() -> [Receipt] {
        return receipts.filter { receipt in
            let calendar = Calendar.current
            
            let receiptMonth = calendar.component(.month, from: receipt.date)
            let receiptYear = calendar.component(.year, from: receipt.date)
            
            return receipt.isBusiness && receiptMonth == selectedMonth && receiptYear == selectedYear
        }
    }
}

#Preview {
    BusinessExpensesView()
}
