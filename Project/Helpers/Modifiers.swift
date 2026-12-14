//
//  BlockBackground.swift
//  Project
//
//  Created by Student on 2026-03-05.
//

import SwiftUI
import UIKit

extension View {
    func backgroundBlockModifier() -> some View {
        self
        .padding(.vertical)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 25))
        .padding(.horizontal, K.Padding.horizontalTabPadding)
    }
}

extension Image {
    func editReciptImageModifier() -> some View {
        self
        .resizable()
        .scaledToFit()
        .frame(height: 100)
    }
}

extension Picker {
    func pickerBackground() -> some View {
        self
        .padding(3)
        .background(Color(.systemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: .infinity))
    }
}

// make a date from a string mugged from sum website
func getDate(dateString: String) -> Date {
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd"
    dateFormatter.locale = Locale(identifier: "en_US_POSIX")
    return dateFormatter.date(from: dateString) ?? Date()
}

// make reports/receipts
extension Receipt {
    static func makeReceipt() -> Receipt {
        Receipt(
            merchant: "",
            date: Date(),
            amount: [0],
            category: [Categories.other.rawValue],
            budgetCategoryId: [nil],
            isBusiness: false,
            isReimbursable: false,
            image: nil
        )
    }
}

extension Report {
    static func makeReport() -> Report {
        Report(
            name: "New Report",
            colorHex: "#FFFFFF"
        )
    }
}
extension BudgetCategory {
    static func makeBudgetCategory(budgetTab: Int) -> BudgetCategory {
        BudgetCategory(
            name: "",
            craCategory: Categories.other.rawValue,
            amount: 0,
            budgetTab: budgetTab
        )
    }
}
// returns the report from id
extension Receipt {
    func report(from reports: [Report]) -> Report? {
        guard let id = reportID else { return nil }
        return reports.first { $0.id == id }
    }
}
















// colors:
// Source - https://stackoverflow.com/a/36342082
// Posted by HardikDG, modified by community. See post 'Timeline' for change history
// Retrieved 2026-04-30, License - CC BY-SA 3.0

extension UIColor {
    var rgbComponents:(red: CGFloat, green: CGFloat, blue: CGFloat, alpha: CGFloat) {
        var r:CGFloat = 0
        var g:CGFloat = 0
        var b:CGFloat = 0
        var a:CGFloat = 0
        if getRed(&r, green: &g, blue: &b, alpha: &a) {
            return (r,g,b,a)
        }
        return (0,0,0,0)
    }
    // hue, saturation, brightness and alpha components from UIColor**
    var hsbComponents:(hue: CGFloat, saturation: CGFloat, brightness: CGFloat, alpha: CGFloat) {
        var hue:CGFloat = 0
        var saturation:CGFloat = 0
        var brightness:CGFloat = 0
        var alpha:CGFloat = 0
        if getHue(&hue, saturation: &saturation, brightness: &brightness, alpha: &alpha){
            return (hue,saturation,brightness,alpha)
        }
        return (0,0,0,0)
    }
    var htmlRGBColor:String {
        return String(format: "#%02x%02x%02x", Int(rgbComponents.red * 255), Int(rgbComponents.green * 255),Int(rgbComponents.blue * 255))
    }
    var htmlRGBaColor:String {
        return String(format: "#%02x%02x%02x%02x", Int(rgbComponents.red * 255), Int(rgbComponents.green * 255),Int(rgbComponents.blue * 255),Int(rgbComponents.alpha * 255) )
    }
}
// Source - https://stackoverflow.com/a/36342082
// Posted by HardikDG, modified by community. See post 'Timeline' for change history
// Retrieved 2026-04-30, License - CC BY-SA 3.0

extension UIColor {
    convenience init?(hexString: String) {
        var hex = hexString.trimmingCharacters(in: .whitespacesAndNewlines)

        if hex.hasPrefix("#") {
            hex.removeFirst()
        }

        guard hex.count == 8,
              let value = UInt64(hex, radix: 16) else {
            return nil
        }

        let r = CGFloat((value >> 24) & 0xFF) / 255
        let g = CGFloat((value >> 16) & 0xFF) / 255
        let b = CGFloat((value >> 8) & 0xFF) / 255
        let a = CGFloat(value & 0xFF) / 255

        self.init(red: r, green: g, blue: b, alpha: a)
    }
}

// use color now to make life more simple
extension Color {
    func toHexString() -> String {
        let uiColor = UIColor(self)
        return uiColor.htmlRGBaColor
    }
}
extension Color {
    init(hex: String, fallback: Color = .primary) {
        if let uiColor = UIColor(hexString: hex) {
            self = Color(uiColor: uiColor)
        } else {
            self = fallback
        }
    }
}
