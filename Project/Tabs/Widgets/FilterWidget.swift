//
//  FilterWidget.swift
//  Project
//
//  Created by Student on 2026-04-22.
//

import SwiftUI

struct FilterWidget: View {
    
    @Binding var minDate: Date
    @Binding var maxDate: Date
    
    @Binding var selectedCategories: Set<Categories>
    @Binding var selectedReports: Set<String>
    
    @Binding var dateConstraint: Bool
    
    @State private var showEditFilters = false
    
    var body: some View {
        NavigationStack {
            
            VStack(alignment: .leading, spacing: 12) {
                
                // filters with edit button
                HStack {
                    Text("Filters")
                    
                    Spacer()
                    
                    Button {
                        showEditFilters = true
                    } label: {
                        Text("Edit")
                            .font(.subheadline.bold())
                            .padding(.horizontal, 15)
                            .padding(.vertical, 5)
                            .background(Color(.systemGroupedBackground).opacity(0.5))
                            .clipShape(RoundedRectangle(cornerRadius: .infinity))
                    }
                }
                
                // date Range
                Text(
                    !dateConstraint ? "Any Date" :
                    "\(minDate.formatted(date: .abbreviated, time: .omitted)) - \(maxDate.formatted(date: .abbreviated, time: .omitted))"
                )
                .font(.subheadline)
                .foregroundStyle(.secondary)
                
                // Selected Categories
                if !selectedCategories.isEmpty {
                    ScrollView(.horizontal) {
                        HStack {
                            ForEach(Array(selectedCategories), id: \.self) { category in
                                Text(category.rawValue)
                                    .font(.caption)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 5)
                                    .background(Color(.systemGroupedBackground).opacity(0.5))
                                    .foregroundStyle(Color("HighlightColor"))
                                    .clipShape(RoundedRectangle(cornerRadius: .infinity))
                            }
                        }
                    }
                }
                
                // Selected Reports
                if !selectedReports.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(Array(selectedReports), id: \.self) { report in
                                Text(report)
                                    .font(.caption)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 5)
                                    .background(Color(.systemGroupedBackground).opacity(0.5))
                                    .foregroundStyle(Color("HighlightColor"))
                                    .clipShape(RoundedRectangle(cornerRadius: .infinity))
                            }
                        }
                    }
                }
                
                // if no filters
                if selectedCategories.isEmpty && selectedReports.isEmpty {
                    Text("No active filters")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal)
            .backgroundBlockModifier()
        }
        
        .sheet(isPresented: $showEditFilters) {
            EditFilterView(minDate: $minDate, maxDate: $maxDate, selectedCategories: $selectedCategories, selectedReports: $selectedReports, dateConstraint: $dateConstraint)
        }
    }
}

#Preview {
    FilterWidget(minDate: .constant(.now), maxDate: .constant(.now), selectedCategories: .constant(Set<Categories>()), selectedReports: .constant(Set<String>()), dateConstraint: .constant(false))
}
