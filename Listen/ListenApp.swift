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
        clientName: "Listen",
        model: "Listen",
        manufacturer: "Steve Rowe"
	)
    
    @ObservedObject var midiHelper = MIDIHelper()
    
    @AppStorage(MIDIHelper.PrefKeys.midiInID)
    var midiInSelectedID: MIDIIdentifier?
    
    @AppStorage(MIDIHelper.PrefKeys.midiInDisplayName)
    var midiInSelectedDisplayName: String?
    
    @AppStorage(MIDIHelper.PrefKeys.midiOutID)
    var midiOutSelectedID: MIDIIdentifier?
    
    @AppStorage(MIDIHelper.PrefKeys.midiOutDisplayName)
    var midiOutSelectedDisplayName: String?
    
    init() {
		try? midiManager.start()
<<<<<<< Updated upstream
		print("Starting MIDI Services")
=======
>>>>>>> Stashed changes
        midiHelper.setup(midiManager: midiManager)
    }
    
    var body: some Scene {
        WindowGroup {
            /*
            PickerView()
            .environmentObject(midiManager)
            .environmentObject(midiHelper)
             */
            ContentView(
                keyStates: midiHelper.keyStates,
                midiInSelectedID: $midiInSelectedID,
                midiInSelectedDisplayName: $midiInSelectedDisplayName,
                midiOutSelectedID: $midiOutSelectedID,
                midiOutSelectedDisplayName: $midiOutSelectedDisplayName
            )
            .environmentObject(midiManager)
            .environmentObject(midiHelper)
            #if os(macOS)
                .toolbar { Spacer() } // coax unified titlebar to show
                .frame(minHeight: 600)
				
            #endif
        }
    }
}
