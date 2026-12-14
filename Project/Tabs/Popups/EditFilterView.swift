//
//  ConfigureChartView.swift
//  Project
//
//  Created by Student on 2026-05-06.
//

import SwiftUI
import SwiftData

struct ConfigureChartView: View {
    
    @Binding public var minDate: Date
    @Binding public var maxDate: Date
    
    // selections
    @Binding public var selectedCategories: Set<Categories>
    @Binding public var selectedReports: Set<String>
    
    @Binding public var dateConstraint: Bool
    
    @Query private var reports: [Report]

    var body: some View {
        VStack {
            
            // toggle
            Toggle("Use Date Constraint", isOn: $dateConstraint)
                .padding(.top)
                .padding(.horizontal, K.Padding.horizontalTabPadding)
            
            // date range
            DatePicker(
                "From",
                selection: $minDate,
                displayedComponents: [.date]
            )
            .padding(.top)
            .padding(K.Padding.horizontalTabPadding)
            .disabled(!dateConstraint)
            .opacity(dateConstraint ? 1 : 0.5)
            
            DatePicker(
                "To",
                selection: $maxDate,
                displayedComponents: [.date]
            )
            .padding(.horizontal, K.Padding.horizontalTabPadding)
            .disabled(!dateConstraint)
            .opacity(dateConstraint ? 1 : 0.5)
            
            // categories multi select
            List(selection: $selectedCategories) {
                Section("Categories") {
                    ForEach(Categories.allCases, id: \.self) { category in
                        
                        Text(category.rawValue)
                            .tag(category) // tag each
                    }
                }
            }
            
            // reports multiselect
            List(selection: $selectedReports) {
                Section("Reports") {
                    ForEach(reports) { report in
                        
                        Text(report.name)
                            .tag(report.name)
                    }
                }
            }
            
            // reset button
            Button {
                selectedCategories.removeAll()
                selectedReports.removeAll()
                
                dateConstraint = false
                
                minDate = .now
                maxDate = .now
                
            } label: {
                Label("Reset Filters", systemImage: "arrow.counterclockwise")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color("DangerColor"))
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .padding()
            
        }
        .background(Color(.systemGroupedBackground))
        // multi select
        .environment(\.editMode, .constant(.active))
    }
}

#Preview {
    ConfigureChartView(minDate: .constant(.now), maxDate: .constant(.now), selectedCategories: .constant([]), selectedReports: .constant([]), dateConstraint: .constant(false))
}
