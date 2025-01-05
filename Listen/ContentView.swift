//
//  ContentView.swift
//  Listener
//
//  Created by Stephen Rowe on 12/10/24.
//

import SwiftUI

struct ContentView: View {
    
    var chords = Chords()
    var midiHelper: MIDIHelper
    @ObservedObject var keyStates: KeyboardState
    
    
    
    init(_ midiHelper: MIDIHelper) {
        self.midiHelper = midiHelper
        keyStates = midiHelper.keyStates
        
        
    }
    
    
    var body: some View {
        
        VStack(spacing: 45){
            PickView()
            Text("MIDI Scale - Notes State: 0 - 119")
            Text(keyStates.getOnOffStatusAll() + chords.getChordName(midiHelper.getArrayNotesOn()))
            Text("Notes On")
            Text(keyStates.getNotesOn())
            ZStack{
                PianoView(midiHelper)
                    .scaleEffect(0.2)
            }
        }
        
        .frame(width: 800,height: 400)
        .padding()
        
    }
}
