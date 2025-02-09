//
//  ContentView.swift
//  Listener
//
//  Created by Stephen Rowe on 12/10/24.
//
import MIDIKit
import SwiftUI


struct ContentView: View {
    
    @ObservedObject var keyStates: KeyboardState
    
    var chords = Chords()
    
    @EnvironmentObject var midiManager: ObservableMIDIManager
    @ObservedObject var midiHelper: MIDIHelper
   /*
    @Binding var midiInSelectedID: MIDIIdentifier?
    @Binding var midiInSelectedDisplayName: String?
    
    @Binding var midiOutSelectedID: MIDIIdentifier?
    @Binding var midiOutSelectedDisplayName: String?
    */
     
    init(_ midiHelper: MIDIHelper){
        self.midiHelper = midiHelper
        self.keyStates = midiHelper.keyStates
    }
    
    
    
    
    
    var body: some View {
        
        HStack{
            //PickerView()
        }
        VStack{
            
            //Color.gray
            //    .cornerRadius(10)
            //   .padding()
           
            
            GroupBox{
                
                Text("MIDI Scale - Notes State: 0 - 119").foregroundColor(.red)
                
                Text(keyStates.notesStateString)
                //var onoff = String(keyStates)
                //Text()
            }
        
            
            GroupBox{
                Text("Notes On").foregroundColor(.red)
                Button("Panic", action: {midiHelper.clear()})
                GroupBox{
                    Text(midiHelper.keyStates.getNotesOn())
                }
            }
            //.padding(20)
            
                Text("Chord Detected").foregroundColor(.red)
                
                    Text(chords.getChordName(midiHelper.getArrayNotesOn()))
                
            
            
            
            ZStack{
                
                    //Color.teal
                    //.cornerRadius(10)
                    //.padding(2)
                    
                VStack{
                    PianoView(midiHelper)
                        .scaleEffect(0.3)
                    //.frame(width: 4010)
                        .frame(width: 1500, height: 170)
                    
                }
                .frame(width: 1800)
                .cornerRadius(20)
                .padding(10)
                }
                //.frame(width: 850)
            }
            .frame(width: 1400)
            .padding(20)
            
        }
        //.frame(width: 1550)
        //.padding(10)
        //.cornerRadius(20)
    
}
             

        


