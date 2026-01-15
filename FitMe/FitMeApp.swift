//
//  FitMeApp.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/19/25.
//

import SwiftUI

@main
struct FitMeApp: App {
    let persistenceController = PersistenceController.shared
    
    @StateObject var viewModel = FoodViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(viewModel)
                .preferredColorScheme(.dark)
        }
    }
}
