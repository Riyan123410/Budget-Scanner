//
//  Home.swift
//  Project
//
//  Created by Student on 2026-03-02.
//

import SwiftUI

struct HomeView: View {
    
    @State private var showMenu : Bool = false
    
    var body: some View {
        
        NavigationStack {
            
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, world!")
            }
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: {
                        showMenu.toggle()
                    }, label: {
                        Image(systemName: "line.3.horizontal")
                    })
                }
            }
            
            
        }
    }
}

#Preview {
    HomeView()
}
