//
//  ExpenseButtons.swift
//  Project
//
//  Created by Student on 2026-03-04.
//

import SwiftUI

struct ExpenseButtonLabelView: View {
    
    @State public var image: UIImage
    @State public var description: UIImage
        
    var body: some View {
    
        VStack {
            Image(systemName: image)
                .resizable()
                .scaledToFit()
                .frame(height: 40)
                .padding(.vertical, 5)
            Text(description.font(.caption)
        }
    }
}
