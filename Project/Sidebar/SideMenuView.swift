//
//  SideMenuView.swift
//  Project
//
//  Created by Student on 2026-03-02.
//

import SwiftUI

struct SideMenuView: View {
    
    @Binding var isShowing : Bool
    
    var body: some View {
        ZStack {
            if isShowing {
                Rectangle()
                    .opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture { isShowing.toggle() }
            }
        }
    }
}

#Preview {
    SideMenuView(isShowing: .constant(true))
}
