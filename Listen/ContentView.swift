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
        
        midiHelper.connectTo("modwave module")
    }
    
    
    var body: some View {
        
        VStack(spacing: 25){
            Text(keyStates.getOnOffStatusAll() + chords.getChordName(midiHelper.getArrayNotesOn()))
            
            HStack(spacing: 0){
                PianoView(midiHelper)
                    .scaleEffect(0.33)
            }
        }
        .frame(width: 1800,height: 600)
        
    }
}
