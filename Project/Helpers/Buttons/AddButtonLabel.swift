//
//  AddButtonLabel.swift
//  Project
//
//  Created by Student on 2026-04-30.
//

import SwiftUI

struct AddButtonLabel: View {
    var body: some View {
        Text("+")
//            .tint(.primary)
            .bold()
            .font(.largeTitle)
            .frame(width: 60, height: 60)
            .background(Color(.secondarySystemGroupedBackground))
//            .background(.accent.opacity(0.75))
            .clipShape(Circle())
            .shadow(color: Color("HighlightColor"), radius: 5)
    }
}


#Preview {
    AddButtonLabel()
}
