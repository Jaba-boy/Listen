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
   
    
    @State var midiManager = ObservableMIDIManager(
        clientName: "Listen",
        model: "Listen",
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
