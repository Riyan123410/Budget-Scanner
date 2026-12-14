//
//  AddReceiptButton.swift
//  Project
//
//  Created by Student on 2026-03-05.
//

import SwiftUI

struct AddReceiptButton: View {
    
    // the selected image for edit receipt
    @Binding public var selectedImage: UIImage?
    // show edit reciept
    @Binding public var showEditReceipt: Bool
    // show widget
    @Binding public var showAddExpense: Bool
    
    @Binding public var showScanningReceipt: Bool
    
    
    var body: some View {
        // h stacks to push the button to the right
        VStack {
            // if showig than show the add expense widget
            if (showAddExpense) {
                AddExpenseWidget(selectedImage: $selectedImage, showEditReceipt: $showEditReceipt, showScanningReceipt: $showScanningReceipt, showAddExpense: $showAddExpense)
                    .shadow(color: Color("HighlightColor"), radius: 5)
            }
            
            HStack {
                Spacer()
                // show widget button
                Button (action: {
                    showAddExpense.toggle()
                }, label: {
                    AddButtonLabel()
                })
            }
        }
        
    }
}

#Preview {
    AddReceiptButton(selectedImage: .constant(UIImage()), showEditReceipt: .constant(false), showAddExpense: .constant(false), showScanningReceipt: .constant(false))
}
