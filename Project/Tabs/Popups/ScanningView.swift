//
//  Scanning.swift
//  Project
//
//  Created by Student on 2026-06-01.
//

import SwiftUI
import SwiftData

struct ScanningView: View {
    
//    @Environment(\.dismiss) private var dismiss
    @Query(sort: \BudgetCategory.name) private var budgetCategories: [BudgetCategory]
    
    var receiptImage: UIImage

    @State private var cycle = false

    @Binding var scannedReceipt: Receipt
    @Binding var showEditReceipt: Bool

    var body: some View {
        ZStack {
            let castedImage = Image(uiImage: receiptImage)
            castedImage
                .resizable()
                .scaledToFit()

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
            .ignoresSafeArea()
            .blur(radius: 70)
//            .opacity(0.9)
            
        }
        .navigationBarBackButtonHidden(true) // hide back button
        
        .task {
            withAnimation(
                .easeInOut(duration: 2)
                .repeatForever(autoreverses: true)
            ) {
                cycle = true
            }
        }
        
        // https://stackoverflow.com/questions/72356143/have-swiftui-progressview-show-for-1-second-before-real-content-shows
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                
                let scanner = Scanning()
                scanner.getReceiptInfo(image: receiptImage)
                
                scannedReceipt = Receipt(merchant: "Dinefine Resturant", date: getDate(dateString: "2025-09-30"), amount: [51.3], category: [Categories.meals.rawValue], budgetCategoryId: [getBudgetCategoryId(searchName: "Restaurants")], reportID: nil, isBusiness: false, isReimbursable: false, image: nil)
                
                showEditReceipt = true
            }
        }
    }
    
    // get the id
    func getBudgetCategoryId(searchName: String) -> UUID? {
        for category in budgetCategories {
            if category.name == searchName {
                return category.id
            }
        }
        
        return nil
    }
}

#Preview {
    ScanningView(receiptImage: UIImage(systemName: "bell")!, scannedReceipt: .constant(.makeReceipt()), showEditReceipt: .constant(false))
}
