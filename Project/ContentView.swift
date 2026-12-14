//
//  ContentView.swift
//  Project
//
//  Created by Student on 2026-03-02.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @State private var showMenu : Bool = false
    @State private var selectedTab: SideMenuOptionModel = SideMenuOptionModel.home
    
    @Environment(\.modelContext) private var context // how to access the model
    
    @State public var selectedTheme: ColorScheme? = nil // dark/light mod
    
    @State public var warningCuttoff: Double = 10
        
    var body: some View {
        // navigation stack to switch views
        NavigationStack {
            
            // zstack to stack sidebar on main menu
            ZStack {
                
                // display home view and side if showing
                TabView (selection: $selectedTab) {
                    HomeView(warningCuttoff: $warningCuttoff).tag(SideMenuOptionModel.home)
                    ExpensesView(selectedTab: $selectedTab).tag(SideMenuOptionModel.expenses)
                    ReportsView().tag(SideMenuOptionModel.reports)
                    BusinessExpensesView().tag(SideMenuOptionModel.businessExpenses)
                    AnalyticsView().tag(SideMenuOptionModel.analytics)
                    BudgetView(warningCuttoff: $warningCuttoff).tag(SideMenuOptionModel.budget)
                    SettingsView(selectedTheme: $selectedTheme, warningCutoff: $warningCuttoff).tag(SideMenuOptionModel.settings)
                }
                //.padding(.horizontal, K.Padding.horizontalTabPadding)
                .padding(.top, showMenu ? 54 : 0)
                .tabViewStyle(.page(indexDisplayMode: .never)) // hide tab view
                .background(Color(.systemGroupedBackground))
                                
                SideMenuView(isShowing: $showMenu, selectedTab: $selectedTab)
            }
            // top toolbarteve
            .toolbar(showMenu ? .hidden : .visible, for: .navigationBar)
            .navigationTitle(selectedTab.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    if (!showMenu) {
                        Button(action: {
                            showMenu.toggle()
                        }, label: {
                            Image(systemName: "line.3.horizontal")
                        })
                    }
                }
            }

        }
        .preferredColorScheme(selectedTheme)

    }
}

#Preview {
    ContentView().font(.system(.body, design: .rounded))
}
