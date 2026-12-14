//
//  EditReceipt.swift
//  Project
//
//  Created by Student on 2026-03-04.
//

import SwiftUI

struct EditReceiptView: View {
    
    var previewImage: UIImage
    // bind showing info so this tab can use it
    @Binding var showInfo: Bool
    
    var body: some View {
        
        Image(uiImage: previewImage)
        
//        VStack {
//            // image
//            Image(uiImage: previewImage)
//                .resizable()
//                .scaledToFit()
//                .frame(height: 100)
//                .cornerRadius(5)
//            Spacer()
//            Text("Apples.. $5")
//                .font(.largeTitle)
//            
//            Spacer()
//            
//            // confirm button
//            Button(action: {
//                showInfo = false
//            }) {
//                Text("Confirm").font(.title)
//                    .foregroundStyle(.black)
//                    .padding()
//                    .padding(.horizontal)
//                    .background(Color.accentColor)
//                    .cornerRadius(20)
//            }
//        }.padding()
    }
}

#Preview {
    EditReceiptView(previewImage: UIImage(systemName: "bell")!, showInfo: .constant(true))
}
