//
//  ContentView.swift
//  Listener
//
//  Created by Stephen Rowe on 12/10/24.
//
import MIDIKit
import SwiftUI


struct ContentView: View {
   //private var midiManager: ObservableMIDIManager
    private var midiManager: MIDIManager
    @ObservedObject var keyStates: KeyboardState
    var midiHelper: MIDIHelper
    var chords = Chords()
    
    init(_ midiHelper: MIDIHelper){
        self.midiManager = midiHelper.midiManager
        self.midiHelper = midiHelper
        self.keyStates = midiHelper.keyStates
        
            
    }
        
        
    
    
    
    var body: some View {
        /*GroupBox{
            List(midiManager.devices.devices) { device in
                Text(device.name)
            }
            List(midiManager.endpoints.inputs) { input in
                Text(input.name)
            }
            List(midiManager.endpoints.outputs) { output in
                Text(output.name)
            }
        }*/
        HStack{
            PickerView()
        }
        VStack{
            Color.gray
                .cornerRadius(10)
                .padding()
            
            GroupBox{
                
                    GroupBox{
                        
                        Text("MIDI Scale - Notes State: 0 - 119").foregroundColor(.red)
                        GroupBox{
                            Text(keyStates.getOnOffStatusAll())
                        }
                    }
                    .padding(20)
                    GroupBox{
                        Text("Notes On").foregroundColor(.red)
                        Button("Panic", action: {midiHelper.clear()})
                        GroupBox{
                            Text(keyStates.getNotesOn())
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
                            .frame(width: 1500, height: 170)
                        //
                    }
                    .frame(width: 1800)
                    .cornerRadius(20)
                    .padding(10)
                //}
                //.frame(width: 850)
            }
            .frame(width: 1400)
            .padding(20)
        }
        
        .frame(width: 1550)
        .padding(10)
        .cornerRadius(20)
       
    }
        
}
   
