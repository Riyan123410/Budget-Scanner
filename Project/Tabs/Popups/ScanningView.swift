//
//  Scanning.swift
//  Project
//
//  Created by Student on 2026-06-01.
//

import SwiftUI

struct Scanning: View {
    var receiptImage: Image

    @State private var cycle = false

    @Binding var doneScanning: Bool
    @State var scannedReceipt: Receipt = Receipt(merchant: "aryans shop", date: .now, amount: [2, 3], category: ["other", "other"], budgetCategoryId: [nil, nil], reportID: nil, isBusiness: false, isReimbursable: false, image: nil)

    var body: some View {
        ZStack {

            MeshGradient(
                width: 2,
                height: 2,
                points: [
                    // top left
                    [0, 0],
                    
//                    [setpoint1 ? 1.2 : -0.2, 0],
                    [cycle ? 1 : 0, cycle ? 1 : 0], // top right
                    
                    [cycle ? 1 : 0, 1], // bottom left
                    
//                    [setpoint1 ? -0.2 : 1.2, 1]
                    [1, cycle ? 0 : 1] // bottom right
                ],
                colors: [
                    Color("HighlightColor").opacity(0.9),
                    Color("HighlightColor").opacity(0.1),
                    Color("HighlightColor").opacity(0.5)
                ]
            )
            .blur(radius: 70)
            .opacity(0.85)
            .blendMode(.plusLighter)
            
            receiptImage
                .resizable()
                .scaledToFit()
        }
        .navigationBarBackButtonHidden(true) // hide back button
        
        .task {
            withAnimation(
                .easeInOut(duration: 2)
                .repeatForever(autoreverses: true)
            ) {
                cycle = true
            }
            
            try? await Task.sleep(for: .seconds(4))

            doneScanning = true
            print("done")
        }
        
    }
}

#Preview {
    Scanning(receiptImage: Image(systemName: "bell"), doneScanning: .constant(true))
}
 

