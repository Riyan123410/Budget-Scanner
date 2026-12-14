//
//  TakePhotoButton.swift
//  Project
//
//  Created by Student on 2026-03-05.
//

import SwiftUI

struct TakePhotoButton: View {
    
    // controls if the camera sheet is shown
    @State private var showingCamera: Bool = false
    // stores the actual UIImage after it has been loaded
    @Binding public var selectedImage: UIImage?
   
    @Binding public var showScanningReceipt: Bool
    @Binding public var showAddExpense: Bool
    
    var body: some View {
        // camera button
        Button(action: {
            showingCamera = true
        }) {
            VStack {
                ExpenseButtonLabel(systemImageName: "camera", description: "Take Photo")
            }
        }
        // shows the camera view as a sheet if showingCamera
        .sheet(isPresented: $showingCamera) {
            // pass binding so CameraView can update selectedImage
            CameraView(image: $selectedImage)
        }
        
        // runs whenever selectedItem changes
        .onChange(of: selectedImage) {
            if selectedImage != nil {
                // show receipt when image changes
                showScanningReceipt = true
                showAddExpense = false
            }
        }
    }
}

#Preview {
    TakePhotoButton(selectedImage: .constant(UIImage(systemName: "bell")), showScanningReceipt: .constant(true), showAddExpense: .constant(false))
}
