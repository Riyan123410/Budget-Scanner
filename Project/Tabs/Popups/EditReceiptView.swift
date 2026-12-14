//
//  EditReceipt.swift
//  Project
//
//  Created by Student on 2026-03-04.
//

import SwiftUI
import SwiftData

struct EditReceiptView: View {
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    var receipt: Receipt
    var previewImage: UIImage?
    
    @Query private var reports: [Report]
    
    @State private var draft: ReceiptDraft
    
    // set all the draft stuff
    init(receipt: Receipt, previewImage: UIImage?) {
        self.receipt = receipt
        self.previewImage = previewImage
        
        _draft = State(initialValue: ReceiptDraft(
            date: receipt.date,
            items: zip(receipt.amount, receipt.category).map {
                ReceiptItemDraft(amount: $0, category: $1)
            },
            reportID: receipt.reportID,
            isBusiness: receipt.isBusiness,
            isReimbursable: receipt.isReimbursable,
            image: receipt.image
        ))
    }
        
    var body: some View {
        VStack {
            ScrollView {
                
                VStack(alignment: .leading) {
                    
                    Text("Receipt")
                        .padding(.horizontal, K.Padding.horizontalTabPadding)
                        .padding(.top, K.Padding.underBackButtonPadding)
                    
                    // image
                    HStack {
                        Spacer()
                        
                        if let image = previewImage {
                            Image(uiImage: image)
                                .editReciptImageModifier()
                            
                        } else if let data = draft.image,
                                  let uiImage = UIImage(data: data) {
                            Image(uiImage: uiImage)
                                .editReciptImageModifier()
                            
                        } else {
                            Image(systemName: "plus.rectangle.on.rectangle")
                                .editReciptImageModifier()
                        }
                        
                        Spacer()
                    }
                    .padding(.bottom, K.Padding.verticalWidgetPadding)
                    
                    // date
                    VStack {
                        DatePicker(
                            "Date",
                            selection: $draft.date,
                            displayedComponents: [.date]
                        )
                        .padding(.horizontal, 25)
                    }
                    .backgroundBlockModifier()
                    .padding(.bottom, K.Padding.verticalWidgetPadding)
                    
                    // items
                    Text("Items")
                        .padding(.horizontal, K.Padding.horizontalTabPadding)
                    
                    VStack(spacing: 12) {
                        // loop thourhg we cant have a list since its a scroll view
                        ForEach($draft.items) { item in
                            // get index cant loop with i since if an item gets deleted crash oh no!
                            let i = draft.items.firstIndex(where: { $0.id == item.id })!
                            
                            AmountWidget(draft: $draft, item: item)
                                .padding(.horizontal, K.Padding.horizontalTabPadding)
                                .padding(.vertical, 12)
                            
                            // divider
                            if i < draft.items.count - 1 {
                                Divider()
                                    .padding(.horizontal, K.Padding.horizontalTabPadding)
                            }
                        }
                        
                        Button (action: {
                            draft.items.append(
                                ReceiptItemDraft(amount: 0, category: "Other")
                            )
                        }, label: {
                            HStack {
                                Image(systemName: "plus.circle.fill")
                                Text("Add Item")
                            }
                        })
                    }
                    .backgroundBlockModifier()
                    .padding(.bottom, K.Padding.verticalWidgetPadding)
                    
                    // report - if empty dont show this widget
                    if !reports.isEmpty {
                        VStack {
                            HStack {
                                Text("Report")
                                    .padding(.leading, K.Padding.horizontalTabPadding)
                                
                                Spacer()
                                
                                Picker("Reports", selection: Binding(
                                    get: { draft.reportID },
                                    set: { draft.reportID = $0 }
                                )) {
                                    ForEach(reports) { report in
                                        Text(report.name)
                                            .tag(Optional(report.id))
                                    }
                                }
                                .pickerBackground()
                                .padding(.trailing, K.Padding.horizontalTabPadding)
                            }
                        }
                        .backgroundBlockModifier()
                        .padding(.bottom, K.Padding.verticalWidgetPadding)
                    }
                    
                    // toggles
                    VStack {
                        Toggle("Business", isOn: $draft.isBusiness)
                            .padding(.horizontal, K.Padding.horizontalTabPadding)
                    }
                    .backgroundBlockModifier()
                    .padding(.bottom, K.Padding.verticalWidgetPadding)
                    
                    if draft.isBusiness {
                        VStack {
                            Toggle("Reimbursable", isOn: $draft.isReimbursable)
                                .padding(.horizontal, K.Padding.horizontalTabPadding)
                        }
                        .backgroundBlockModifier()
                        .padding(.bottom, K.Padding.verticalWidgetPadding)
                    } else {
                        Spacer()
                    }
                }
            }
            
            // actions
            
            HStack {
                Spacer()
                // delete
                Button {
                    context.delete(receipt)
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
                // save
                Button("Confirm") {
                    
                    receipt.date = draft.date
                    receipt.amount = draft.items.map { $0.amount }
                    receipt.category = draft.items.map { $0.category }
                    receipt.reportID = draft.reportID
                    receipt.isBusiness = draft.isBusiness
                    receipt.isReimbursable = draft.isReimbursable
                    
                    if let image = previewImage {
                        receipt.image = image.pngData()
                    } else {
                        receipt.image = draft.image
                    }
                    
                    context.insert(receipt)
                    dismiss()
                }
                .padding(.horizontal, 30)
                .backgroundBlockModifier()
                
                Spacer()
            }
            .padding(.bottom, K.Padding.verticalWidgetPadding)
        }
        .ignoresSafeArea()
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    let previewReceipt = Receipt(
        date: .now,
        amount: [12.5],
        category: ["Other"],
        isBusiness: false,
        isReimbursable: false,
        image: nil
    )
    
    EditReceiptView(receipt: previewReceipt, previewImage: nil,)
}
