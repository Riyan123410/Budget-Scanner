//
//  EditReceipt.swift
//  Project
//
//  Created by Student on 2026-03-04.
//

import SwiftUI
import SwiftData

struct EditReportView: View {
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    var report: Report
    
    @State private var draft: ReportDraft
    @State private var showAddReceipts: Bool = false
    @State private var showExportPreview: Bool = false
    
    @Query(sort: \Receipt.date, order: .reverse) private var receipts: [Receipt]
    
    // same init thing to make a draft so changes arent instant
    init(report: Report) {
        self.report = report
        
        _draft = State(initialValue: ReportDraft(
            name: report.name,
            color: Color(hex: report.colorHex)
        ))
    }
    
    var body: some View {
        NavigationStack {
            
            VStack {
                ScrollView {
                    
                    VStack(spacing: K.Padding.verticalWidgetPadding) {
                        
                        // title
                        HStack {
                            Text("Report")
                                .padding(.horizontal, K.Padding.horizontalTabPadding)
                                .padding(.top, K.Padding.underBackButtonPadding)
                            Spacer()
                        }
                        
                        // name field
                        VStack {
                            HStack {
                                Image(systemName: "square.and.pencil")
                                TextField("Report Name", text: $draft.name)
                            }
                            .padding(.horizontal, K.Padding.horizontalTabPadding)
                        }
                        .backgroundBlockModifier()
                        
                        // color picker
                        VStack {
                            HStack {
                                Text("Color")
                                    .padding(.leading, K.Padding.horizontalTabPadding)
                                
                                Spacer()
                                
                                ColorPicker("", selection: $draft.color)
                                    .padding(.trailing, K.Padding.horizontalTabPadding)
                            }
                        }
                        .backgroundBlockModifier()
                        
                        // expenses
                        let filteredReceipts = getReceiptList()
                        
                        VStack(alignment: .leading, spacing: 0) {
                            // loop through each - cant do a list cuz we are in a scroll view
                            ForEach(0..<filteredReceipts.count, id: \.self) { i in
                                NavigationLink {
                                    EditReceiptView(receipt: filteredReceipts[i], previewImage: nil)
                                } label: {
                                    HStack {
                                        ExpenseItem(receipt: filteredReceipts[i])
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundStyle(.tertiary)
                                    }
                                    .padding(.horizontal, K.Padding.horizontalTabPadding)
                                    .padding(.vertical, K.Padding.verticalListPadding)
                                }
                                .tint(.primary)
                                
                                if i < filteredReceipts.count - 1 {
                                    Divider()
                                        .padding(.leading, K.Padding.horizontalTabPadding)
                                }
                            }
                        }
                        .backgroundBlockModifier()
                        
                        // add receipts
                        Button {
                            showAddReceipts = true
                        } label: {
                            Text("Add Receipt")
                                .padding(.horizontal, 30)
                        }
                        .backgroundBlockModifier()
                    }
                }
                
                // confirm and delete
                HStack {
                    Spacer()
                    
                    // delete
                    Button {
                        context.delete(report)
                        dismiss()
                    } label: {
                        Circle()
                            .fill(Color(.secondarySystemGroupedBackground))
                            .frame(width: 50)
                            .overlay(
                                Image(systemName: "trash")
                            )
                    }
                    .tint(Color("DangerColor"))
                    
                    // confirm
                    Button {
                        save()
                        dismiss()
                    } label: {
                        Text("Confirm")
                            .padding(.horizontal, 30)
                    }
                    .backgroundBlockModifier()
                    
                    Button {
                        showExportPreview = true
                    } label: {
                        Circle()
                            .fill(Color(.secondarySystemGroupedBackground))
                            .frame(width: 50)
                            .overlay(
                                Image(systemName: "square.and.arrow.down")
                            )
                    }
                    
                    Spacer()
                }
                .padding(.bottom, K.Padding.verticalWidgetPadding)
            }
            .ignoresSafeArea()
            .background(Color(.systemGroupedBackground))
            
            
            .sheet(isPresented: $showAddReceipts) {
                ReceiptPickerView(report: report)
            }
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
    
    //  functions to get stuff
    
    func getReceiptList() -> [Receipt] {
        receipts.filter { $0.reportID == report.id }
    }
    
    func save() {
        report.name = draft.name
        report.colorHex = draft.color.toHexString()
        context.insert(report)
        
        try? context.save()
    }
}

#Preview {
    EditReportView(report: .makeReport())
}
