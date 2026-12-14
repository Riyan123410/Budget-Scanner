//
//  Charts.swift
//  Project
//
//  Created by Student on 2026-05-06.
//

import SwiftUI
import SwiftData
import Charts

// chart model
struct ChartEntry: Identifiable {
    let id = UUID()
    let date: Date
    let category: String
    let value: Float
}

// pi chart view
struct PiChartView: View {

    @Query(sort: \Receipt.date) var receipts: [Receipt]
    @Query var reports: [Report]
    
    // fitlers
    var minDate: Date
    var maxDate: Date
    var includedReports: [String]
    var includedCategories: [String]
    var usingDateConstraint: Bool
    
    // legend stuff
    var showLegend: Bool


    var body: some View {

        let data = buildChartEntries(
            minDate: editDate(usingConstraint: usingDateConstraint, isMin: true, date: minDate),
            maxDate: editDate(usingConstraint: usingDateConstraint, isMin: false, date: maxDate),
            includedReports: includedReports, includedCategories: includedCategories, receipts: receipts, reports: reports)
        let pieData = organizeChartData(data: data)

        if !pieData.isEmpty {
            Chart {
                // loop thorugh teh kyes and sort it by highest value - works with foreach by turning it into a list of tuples
                ForEach(pieData.sorted(by: { $0.value > $1.value }), id: \.key) { category, value in
                    SectorMark(
                        angle: .value("Amount", value),
                        innerRadius: .ratio(0.6),
                        angularInset: 2
                    )
                    .cornerRadius(5)
                    .foregroundStyle(by: .value("Category", category))
                }
            }
            .frame(width: 320, height: 320)
            .chartForegroundStyleScale([
                Categories.meals.rawValue: .orange,
                Categories.vehicle.rawValue: .blue,
                Categories.travel.rawValue: .teal,
                Categories.officeSupplies.rawValue: .purple,
                Categories.advertising.rawValue: .pink,
                Categories.rent.rawValue: .yellow,
                Categories.utilities.rawValue: .cyan,
                Categories.insurance.rawValue: .green,
                Categories.other.rawValue: .gray
            ])
            .chartLegend(position: .bottom)
            .chartLegend(showLegend ? .visible : .hidden)

        } else {
            emptyView
        }
    }
}

// bar chart view
struct BarChartView: View {

    @Query(sort: \Receipt.date) var receipts: [Receipt]
    @Query var reports: [Report]

    var minDate: Date
    var maxDate: Date
    var includedReports: [String]
    var includedCategories: [String]
    var usingDateConstraint: Bool

    var body: some View {
        
        let chartData = buildChartEntries(
            minDate: editDate(usingConstraint: usingDateConstraint, isMin: true, date: minDate),
            maxDate: editDate(usingConstraint: usingDateConstraint, isMin: false, date: maxDate),
            includedReports: includedReports, includedCategories: includedCategories, receipts: receipts, reports: reports)
            .sorted { $0.date < $1.date }

        if !chartData.isEmpty {
            Chart {
                ForEach(chartData) { entry in
                    BarMark(
                        x: .value("Date", entry.date),
                        y: .value("Amount", entry.value)
                    )
                    .foregroundStyle(getForegroundStyle(category: entry.category))
                    .position(by: .value("Category", entry.category))
                }
            }
            .frame(width: 320, height: 320)

        } else {
            emptyView
        }
    }
}



// when there is no data
var emptyView: some View {
    RoundedRectangle(cornerRadius: 15)
        .fill(Color(.secondarySystemGroupedBackground))
        .frame(width: 320, height: 320)
        .overlay {
            Text("No Data")
                .foregroundStyle(.secondary)
        }
}

func editDate(usingConstraint: Bool, isMin: Bool, date: Date) -> Date {
    if !usingConstraint {
        if isMin {
            return Date.distantPast
        }
        return Date.distantFuture
    }
    return date
}
