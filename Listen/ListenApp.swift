//
//  ListenApp.swift
//  Listen
//
//  Created by Stephen Rowe on 12/27/24.
//
//


import SwiftUI

@main
struct ListenApp: App {
    var helper = MIDIHelper()
    var body: some Scene {
        WindowGroup {
            ContentView(helper)
        }
        .frame(width: 1800,height: 600)
        
    }
}
