//
//  SandwichesApp.swift
//  Sandwiches
//
//  Created by Carmine on 8/15/25.
//

import SwiftUI

@main
struct SandwichesApp: App {
    @State private var store = SandwichStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView(store: store)
        }
    }
}
