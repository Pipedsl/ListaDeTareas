//
//  SwiftDataToDosApp.swift
//  SwiftDataToDos
//
//  Created by Felipe Navarrete Navarrete on 26-09-25.
//

import SwiftUI
import SwiftData

@main
struct SwiftDataToDosApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Tarea.self)
    }
}
