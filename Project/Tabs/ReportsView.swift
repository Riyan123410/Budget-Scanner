//
//  ReportsView.swift
//  Project
//
//  Created by Student on 2026-04-22.
//

import SwiftUI
import SwiftData

struct ReportsView: View {
    
    @State private var showEditReports = false

    @Query(sort: \Report.name) private var reports: [Report]
    @Environment(\.modelContext) private var context
        
    var body: some View {
        
        NavigationStack {
            ZStack {
                
                VStack {
                    
//                    FilterWidget()
                    
                    List(reports) { report in
                        NavigationLink {
                            EditReportView(report: report)
                        } label: {
                            ReportItem(report: report)
                        }
                    }
                    .scrollContentBackground(.hidden)
                    .background(Color(.systemGroupedBackground))
                    
                    Spacer()
                    
                    // debug remove everything button
//                    Button( action: {
//                        do {
//                            try context.delete(model: Report.self)
//                            try context.save()
//                            // do it twice cuz its not working idk
//                            try context.delete(model: Report.self)
//                            try context.save()
//                        } catch {
//                            print("Failed to clear all report data")
//                        }
//                    }, label: {
//                        Text("DEBUG - Delete everything\n Crashes preview :)")
//                    })
//                    .padding(.horizontal)
//                    .backgroundBlockModifier()
                }
                
                // go to edit report
                .navigationDestination(isPresented: $showEditReports) {
                    EditReportView(report: .makeReport())
                }
                
                // add report button
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button {
                            showEditReports = true
                        } label: {
                            AddButtonLabel()
                        }
                        // padding because the safe area is being ignored?
                        .padding(35)
                    }
                }
                
            }

        }
    
    }
}

#Preview {
    ReportsView()
}
