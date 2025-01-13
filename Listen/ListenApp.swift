//
//  ListenApp.swift
//  Listen
//
//  Created by Stephen Rowe on 12/27/24.
//
//
import MIDIKit


import SwiftUI


@main
struct ListenApp: App {
   
    
    @ObservedObject var midiManager = ObservableMIDIManager(
        clientName: "Listener",
        model: "Listener",
        manufacturer: "S Rowe"
    )
    
    
    var body: some Scene {
        let helper = MIDIHelper(midiManager)
        WindowGroup {
            
            ContentView(helper)
                .environmentObject(midiManager)
        }
    }
}
