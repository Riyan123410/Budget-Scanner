//
//  FilterHelpers.swift
//  Project
//
//  Created by Student on 2026-05-22.
//

import SwiftUI
import SwiftData


func getBudgetCategoryNames(budgetCategories: [BudgetCategory]) -> [String] {
    var names: [String] = []
    for category in budgetCategories {
        names.append(category.name)
    }
    return names
}

// total based on category
func getTotalByBudgetCategory(targetCategoryId: UUID, receipts: [Receipt]) -> Float {
    var total: Float = 0
    
    for receipt in receipts {
        // loop thorugh all bugdet categoris
        for i in 0..<receipt.budgetCategoryId.count {
            // if it matches add to total
            if receipt.budgetCategoryId[i] == targetCategoryId {
                total += receipt.amount[i]
            }
        }
    }
    
    return total
}
// get warnings
func getWarningCategories(budgetCategories: [BudgetCategory], receipts: [Receipt], warningCutoff: Double) -> [BudgetCategory] {
    var warnings: [BudgetCategory] = []
    
    for category in budgetCategories {
        let spent = getTotalByBudgetCategory(targetCategoryId: category.id, receipts: receipts)

        if category.amount - spent < category.amount * Float(warningCutoff) / 100 {
            warnings.append(category)
        }
    }

    return warnings
}

// make all entryes for a chart
func buildChartEntries(
    minDate: Date,
    maxDate: Date,
    includedReports: [String],
    includedCategories: [String],
    receipts: [Receipt],
    reports: [Report]
) -> [ChartEntry] {
    
    // filter receipts
    let filtered = filterReceipts(
        minDate: minDate,
        maxDate: maxDate,
        includedReports: includedReports,
        includedCategories: includedCategories,
        receipts: receipts,
        reports: reports
    )
    
    var result: [ChartEntry] = []

    for receipt in filtered {
        // make the date the start so receipts of the same day stack
        let date = Calendar.current.startOfDay(for: receipt.date)
        
        let count = min(receipt.amount.count, receipt.category.count)
        // make each index line up so the category is equal to amount index
        for i in 0..<count {
            if  includedCategories.contains(receipt.category[i]) || includedCategories.isEmpty {
                result.append( ChartEntry( date: date, category: receipt.category[i], value: receipt.amount[i] ) )
            }
        }
    }

    return result
}

// filter out receipt that arent used
func filterReceipts(
    minDate: Date,
    maxDate: Date,
    includedReports: [String],
    includedCategories: [String],
    receipts: [Receipt],
    reports: [Report]
) -> [Receipt] {

    receipts.filter { receipt in
        
        let isInDateRange = receipt.date >= minDate && receipt.date <= maxDate

        let reportName = receipt.report(from: reports)?.name ?? "None"
        let matchesReport = includedReports.isEmpty || includedReports.contains(reportName)

        let matchesCategory =
            includedCategories.isEmpty ||
            receipt.category.contains(where: includedCategories.contains)

        return isInDateRange && matchesReport && matchesCategory
    }
}
// organizes the chart data for only pi charts so :
// category : total of that category from the list of chart entryes
func organizeChartData(data: [ChartEntry]) -> [String : Float] {
    let grouped = Dictionary(grouping: data) { $0.category }

    var oragnizedData: [String: Float] = [:]

    // go through each key and valyes in the grouped data
    for (category, entries) in grouped {
        var total: Float = 0
        // add up each total
        for entry in entries {
            total += entry.value
        }

        oragnizedData[category] = total
    }
    return oragnizedData
}

// getthe total per day reutrning
func calculateTotalPerDay(chartData: [ChartEntry]) -> [Date: Float] {
    var groupedTotals: [Date: Float] = [:]

    // get everything in chart data
    for entry in chartData {
        // align eveyrhting to be start of day
        let day = Calendar.current.startOfDay(for: entry.date)
        
        // nil check
        if groupedTotals[day] == nil {
            groupedTotals[day] = 0
        }
        groupedTotals[day]! += entry.value
    }

    return groupedTotals
}

// colors for categories
func getForegroundStyle(category: String) -> Color {
    let enumCategories = Categories(rawValue: category)

    switch enumCategories {
    case .other: return .gray
    case .meals: return .orange
    case .vehicle: return .blue
    case .travel: return .teal
    case .officeSupplies: return .purple
    case .advertising: return .pink
    case .rent: return .yellow
    case .utilities: return .cyan
    case .insurance: return .green
    case .none: return .gray
    }
}
