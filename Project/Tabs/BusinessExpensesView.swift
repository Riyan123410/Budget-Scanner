//
//  BusinessExpenses.swift
//  Project
//
//  Created by Student on 2026-05-19.
//

import SwiftUI

struct BusinessExpenses: View {
    var body: some View {
        
        FilterWidget()
        
        List(Categories) { category in
            Text("bruh")
        }
        
    }
}

#Preview {
    BusinessExpenses()
}
