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
        //self.path(in: rect)
            
        VStack(spacing: 45){
            GroupBox{
                PickView()
            }
            GroupBox{
                Text("MIDI Scale - Notes State: 0 - 119")
                
                Text(keyStates.getOnOffStatusAll())
            }
            GroupBox{
                Text("Notes On")
                Text(keyStates.getNotesOn())
                
            }
            GroupBox{
                Text("Chord Detected")
                Text(chords.getChordName(midiHelper.getArrayNotesOn()))
                
            }
            
            
            ZStack{
                GroupBox{
                    VStack{
                        
                        PianoView(midiHelper)
                            .scaleEffect(0.5)
                        
                        Button("Panic", action: {midiHelper.clear()})
                    }
                }
            }
            .padding(20.0)
            
        }
        
        .frame(width: 1800,height: 750)
        .padding()
       
    }
        
}

