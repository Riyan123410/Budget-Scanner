//
//  AnalyticsView.swift
//  Project
//
//  Created by Student on 2026-05-02.
//

import SwiftUI
//import SwiftData
//import Charts

struct AnalyticsView: View {
    
    @State private var showConfigurePiChart: Bool = false
    
    @State public var piMinDate: Date = getDate(dateString: "2026-04-01")
    @State public var piMaxDate: Date = getDate(dateString: "2026-05-31")
    
    @State public var piSelectedReports = Set<String>()
    @State public var piSelectedCategories = Set<Categories>()
    
    @State public var dateConstraint: Bool = false
    
    var body: some View {
        ZStack {
            ScrollView {
                
                NavigationStack {
                    
                    VStack {
                        
                        // charts
                        PiChartView(minDate: piMinDate, maxDate: piMaxDate, includedReports: Array(piSelectedReports), includedCategories: piSelectedCategories.map { $0.rawValue }, usingDateConstraint: dateConstraint, showLegend: true)
                        
                        BarChartView(minDate: piMinDate, maxDate: piMaxDate, includedReports: Array(piSelectedReports), includedCategories: piSelectedCategories.map { $0.rawValue }, usingDateConstraint: dateConstraint)
                        
                        //LineChartView(minDate: piMinDate, maxDate: piMaxDate, includedReports: Array(piSelectedReports), includedCategories: piSelectedCategories.map { $0.rawValue })
                    }
                    
                    .sheet(isPresented: $showConfigurePiChart) {
                        EditFilterView(minDate: $piMinDate, maxDate: $piMaxDate, selectedCategories: $piSelectedCategories, selectedReports: $piSelectedReports, dateConstraint: $dateConstraint)
                    }
                    
                }
            }
            
            
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button {
                        showConfigurePiChart = true
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 22))
                            .padding()
                            .background(Color(.secondarySystemGroupedBackground))
                            .clipShape(Circle())
                    }
                    .shadow(color: Color("HighlightColor"), radius: 5)
                    .padding(35)
                }
            }
            
            
        }
    }
}




#Preview {
    AnalyticsView()
}
