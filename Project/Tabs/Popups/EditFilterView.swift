//
//  ConfigureChartView.swift
//  Project
//
//  Created by Student on 2026-05-06.
//

import SwiftUI
import SwiftData

struct EditFilterView: View {
    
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
                .padding(.top, 35)
                .padding(.horizontal, K.Padding.horizontalTabPadding)
            
            // date range
            DatePicker(
                "From",
                selection: $minDate,
                displayedComponents: [.date]
            )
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
                selectedCategories = []
                selectedReports = []
                
                dateConstraint = false
                
                minDate = .now
                maxDate = .now
                
            } label: {
                HStack {
                    Image(systemName: "arrow.counterclockwise")
                    Text("Reset Filters")
                }
                .padding(.vertical, 15)
                .padding(.horizontal, K.Padding.horizontalTabPadding)
            }
            .background(Color("DangerColor"))
            .tint(.primary)
            .clipShape(RoundedRectangle(cornerRadius: .infinity))
        }
        .background(Color(.systemGroupedBackground))
        // multi select
        .environment(\.editMode, .constant(.active))
    }
}

#Preview {
    EditFilterView(minDate: .constant(.now), maxDate: .constant(.now), selectedCategories: .constant([]), selectedReports: .constant([]), dateConstraint: .constant(false))
}
