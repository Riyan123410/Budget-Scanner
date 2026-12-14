//
//  Home.swift
//  Project
//
//  Created by Student on 2026-03-02.
//

import SwiftUI

struct HomeView: View {
    
    var body: some View {
        
        VStack (alignment: .leading) {
            // account
            HStack {
                VStack {
                    SideMenuHeaderView()
                }
                Spacer()
            }.padding(.vertical)
            
            // add expense
            VStack (alignment: .leading) {
                Text("Add Expense").padding(.bottom, 10)
                
                HStack {
                    Spacer()
                    ForEach(ExpenseButtons.allCases) { option in
                        AddExpense(icon: option.SystemImageName, description: option.description)
                        Spacer()
                    }
                }.padding(.bottom, 10)
            }
            .padding()
            .background(.blue)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            
            
            Spacer()
        }.padding(.horizontal, 25)
    }
}

struct AddExpense: View {
    
    let icon: String
    let description: String
    
    var body: some View {
        VStack {
            Image(systemName: icon)
            Text(description)
        }
    }
}

#Preview {
    HomeView()
}
