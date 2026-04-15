//
//  PanQuesoApp.swift
//  PanQueso
//
//  Created by Gabriel Mc Gann on 04/04/2026.
//

import SwiftData
import SwiftUI

@main
struct PanQuesoApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                MainView()
            }
        }
        .modelContainer(for: SavedPlayerEntity.self)
    }
}
