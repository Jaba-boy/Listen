//
//  ContentView.swift
//  Listener
//
//  Created by Stephen Rowe on 12/10/24.
//
import MIDIKit
import SwiftUI



struct ContentView: View {
    
    var midiHelper: MIDIHelper
    var chords = Chords()
    
    @ObservedObject var keyStates: KeyboardState
    init(_ midiHelper: MIDIHelper){
        self.midiHelper = midiHelper
        self.keyStates = midiHelper.keyStates
    }
    
    
    
    var body: some View {
      
        ZStack{
            Color.clear
                .cornerRadius(10)
                .padding(40)
            GroupBox{
                //Color.gray
                GroupBox{
                    //GroupBox{
                    //    PickView()
                    //}
                    
                    GroupBox{
                        
                        Text("MIDI Scale - Notes State: 0 - 119").foregroundColor(.red)
                        GroupBox{
                            Text(midiHelper.keyStates.getOnOffStatusAll())
                        }
                    }
                    .padding(20)
                    GroupBox{
                        Text("Notes On").foregroundColor(.red)
                        Button("Panic", action: {midiHelper.clear()})
                        GroupBox{
                            Text(midiHelper.keyStates.getNotesOn())
                        }
                    }
                    .padding(20)
                    GroupBox{
                        Text("Chord Detected").foregroundColor(.red)
                        GroupBox{
                            Text(chords.getChordName(midiHelper.getArrayNotesOn()))
                        }
                    }
                //}
                
                //ZStack{
                    GroupBox{
                   //Color.teal
                        //.cornerRadius(10)
                        //.padding(2)
                        //VStack{
                            
                        PianoView(midiHelper)
                            .scaleEffect(0.3)
                            //.frame(width: 4010)
                            .frame(width: 1900, height: 300)
                        //
                    }
                    .frame(width: 1800)
                    .cornerRadius(10)
                    .padding(20)
                }
                //.frame(width: 850)
            }
            .frame(width: 1400)
            .padding(20)
        }
        
        .frame(width: 1900)
        .padding(40)
        .cornerRadius(10)
       
    }
        
}
   
