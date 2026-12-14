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
    
    @Query(sort: \Receipt.date, order: .reverse) private var receipts: [Receipt]
        
    private var receipt: Receipt
    private var previewImage: UIImage?
    
    @Query private var reports: [Report]
    
    @State private var draft: ReceiptDraft
    
    // set all the draft stuff
    init(receipt: Receipt, previewImage: UIImage?) {
        self.receipt = receipt
        self.previewImage = previewImage
        
        _draft = State(initialValue: ReceiptDraft(
            merchant: receipt.merchant,
            date: receipt.date,
            items: zip(
                zip(receipt.amount, receipt.category),
                receipt.budgetCategoryId
            ).map {
                ReceiptItemDraft(
                    amount: $0.0,
                    category: $0.1,
                    budgetCategoryId: $1
                )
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
                    
                    // name
                    Text("Merchant")
                        .padding(.horizontal, K.Padding.horizontalTabPadding)
                        
                    VStack {
                        
                        HStack {
                            TextField("Merchant Name", text: $draft.merchant)
                                .padding(.vertical, 5)
                                .padding(.horizontal, K.Padding.horizontalTabPadding)
                        }
                    }
                    .backgroundBlockModifier()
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
                    
                    VStack() {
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
                                ReceiptItemDraft(amount: 0, category: Categories.other.rawValue, budgetCategoryId: nil)
                            )
                        }, label: {
                            HStack {
                                Image(systemName: "plus.circle.fill")
                                Text("Add Item")
                            }
                            .padding(10)
                            .shadow(color: Color(.systemGroupedBackground), radius: 10)
//                            .background(Color(.systemGray5))
//                            .clipShape(RoundedRectangle(cornerRadius: 50))
                        })
                    }
                    .backgroundBlockModifier()
                    .padding(.bottom, K.Padding.verticalWidgetPadding)
                    
                    // report
                    VStack {
                        HStack {
                            Text("Report")
                                .padding(.leading, K.Padding.horizontalTabPadding)
                            
                            Spacer()
                            
                            Picker("Report", selection: $draft.reportID) {
                                Text("None") // add a none option
                                    .tag(nil as UUID?)
                                
                                // only show if not empty
                                if !reports.isEmpty {
                                    ForEach(reports) { report in
                                        Text(report.name)
                                            .tag(report.id as UUID?) // tag this as an option uuid
                                    }
                                }
                            }
                            .pickerBackground()
                            .padding(.trailing, K.Padding.horizontalTabPadding)
                            
                        }
                    }
                    .backgroundBlockModifier()
                    .padding(.bottom, K.Padding.verticalWidgetPadding)
                    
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
                    
                    receipt.merchant = draft.merchant
                    receipt.date = draft.date
                    receipt.amount = draft.items.map { $0.amount }
                    receipt.category = draft.items.map { $0.category }
                    receipt.budgetCategoryId = draft.items.map { $0.budgetCategoryId }
                    receipt.reportID = draft.reportID
                    receipt.isBusiness = draft.isBusiness
                    receipt.isReimbursable = draft.isReimbursable
                    
                    if let image = previewImage {
                        receipt.image = image.pngData()
                    } else {
                        receipt.image = draft.image
                    }
                    
                    if receipt.modelContext == nil {
                        context.insert(receipt)
                    }
                    print(receipts)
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
        merchant: "Test",
        date: .now,
        amount: [12.5],
        category: [Categories.other.rawValue],
        budgetCategoryId: [nil],
        isBusiness: false,
        isReimbursable: false,
        image: nil
    )
    
    EditReceiptView(receipt: previewReceipt, previewImage: nil,)
}
