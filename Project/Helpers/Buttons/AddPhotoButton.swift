//
//  AddPhotoButton.swift
//  Project
//
//  Created by Student on 2026-03-04.
//

import SwiftUI
import PhotosUI

struct AddPhotoButton: View {
    
    // selected item from the photo picker
    @State private var selectedItem: PhotosPickerItem?
    // actual UIImage after it has been loaded
    @Binding public var selectedImage: UIImage?
    @Binding public var showAddExpense: Bool
    
    @Binding public var showScanningReceipt: Bool
    
    var body: some View {
        // upload photo button
        // binds the selected item to selectedItem
        PhotosPicker(selection: $selectedItem, matching: .images) {
            VStack {
                ExpenseButtonLabel(systemImageName: "square.and.arrow.up", description: "Upload Photo")
            }
        }
        // runs whenever selected item changes
        .onChange(of: selectedItem) {
            // use the new item of selected item, previous item(_) is not needed
            _, newItem in
            
            // make sure a new item exists
            if let newItem = newItem {
                Task {
                    // try to load the image data
                    if let data = try? await newItem.loadTransferable(type: Data.self),
                       let image = UIImage(data: data) {
                        
                        // save loaded image into state
                        selectedImage = image
                        showScanningReceipt = true
                        showAddExpense = false
                    }
                }
            }
        }
    }
}

#Preview {
    AddPhotoButton(selectedImage: .constant(UIImage(systemName: "bell")), showAddExpense: .constant(false), showScanningReceipt: .constant(false))
}
