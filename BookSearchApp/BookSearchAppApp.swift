//
//  BookSearchAppApp.swift.swift
//  BookSearchApp
//
//  Created by woodsj on 3/30/26.
//

import SwiftUI
internal import CoreData

@main
struct BookSearchAppApp: App {
    
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
