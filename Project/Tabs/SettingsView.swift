//
//  SettingsView.swift
//  Project
//
//  Created by Student on 2026-05-23.
//

import SwiftUI


struct SettingsView: View {

    @Binding var selectedTheme: ColorScheme?
    
    @State private var currencySelected: String = "CAD ($)"
    @State private var connectionSelected: String = "Card"
    
    private let currencies: [String] = [
        "CAD ($)",
        "USD ($)"
    ]
    
    // warning cutoff
    @Binding public var warningCutoff: Double

    var body: some View {
        ScrollView {
            
            VStack(alignment: .leading) {
                
                // theme
                Text("Appearance").padding(.horizontal, K.Padding.horizontalTabPadding)
                Picker("Appearance", selection: $selectedTheme) {
                    
                    Text("Automatic")
                        .tag(nil as ColorScheme?)
                    
                    Text("Dark")
                        .tag(ColorScheme.dark as ColorScheme?)
                    
                    Text("Light")
                        .tag(ColorScheme.light as ColorScheme?)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, K.Padding.horizontalTabPadding)
                .padding(.bottom, K.Padding.verticalWidgetPadding)
                
                // conectiosn
                Text("Connections").padding(.horizontal, K.Padding.horizontalTabPadding)
                VStack {
                    
                    Picker("Connections", selection: $connectionSelected) {
                        Text("Card")
                            .tag("Card")
                        Text("Gmail")
                            .tag("Gmail")
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, K.Padding.horizontalTabPadding)
                    .padding(.bottom, 10)
                    
                    Text("Add a connection to automatically update your expenses")
                    HStack {
                        Image(systemName: "plus.circle.fill")
                        Text(connectionSelected == "Card" ? "Add Card" : "Add Gmail Acount")
                    }
                    .foregroundStyle(.accent)
                    .shadow(color: Color(.systemGroupedBackground), radius: 10)
                    .padding(10)
                    
                }
                .backgroundBlockModifier()
                .padding(.bottom, K.Padding.verticalWidgetPadding)
                
                // other settings
                Text("Country").padding(.horizontal, K.Padding.horizontalTabPadding)
                VStack(alignment: .leading) {
                    HStack {
                        
                        Text("Currency").padding(.horizontal, K.Padding.horizontalTabPadding)
                        
                        Spacer()
                        Picker("Currency", selection: $currencySelected) {
                            ForEach(Array(currencies), id:\.self) { currency in
                                Text(currency)
                            }
                        }
                        .pickerBackground()
                        .padding(.horizontal)
                        
                    }
                    
                    
                    Divider()
                        .padding(.vertical, 5)
                        .padding(.horizontal, K.Padding.horizontalTabPadding)
                    
                    HStack() {
                        Text("Categories")
                            .padding(.horizontal, K.Padding.horizontalTabPadding)
                        Spacer()
                        FakeButton(text: "Edit Categories")
                    }
                    
                }
                .backgroundBlockModifier()
                .padding(.bottom, K.Padding.verticalWidgetPadding)
                
                Text("Budget")
                    .padding(.horizontal, K.Padding.horizontalTabPadding)
                VStack(alignment: .leading) {
                    HStack {
                        Text("Warning Cutoff").padding(.leading)
                        Spacer()
                        Slider(value: $warningCutoff, in: 0...100)
                        Text(String(Int(warningCutoff)) + "%")
                            .padding(.horizontal, K.Padding.horizontalTabPadding)
                    }
                }
                .backgroundBlockModifier()
                .padding(.bottom, K.Padding.verticalWidgetPadding)
                
                Spacer()
                
            }
            
        }
    }
}



#Preview {
    SettingsView(selectedTheme: .constant(nil), warningCutoff: .constant(10))
}

//.foregroundStyle(Color("DangerColor"))

struct FakeButton: View {
    
    var text: String
    
    var body: some View {
        Text(text)
            .foregroundStyle(.accent)
            .padding(10)
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: .infinity))
            .padding(.horizontal, K.Padding.horizontalTabPadding)
    }
}
