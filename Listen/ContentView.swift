//
//  ContentView.swift
//  Listener
//
//  Created by Stephen Rowe on 12/10/24.
//
import MIDIKit
import MIDIKitUI
import SwiftUI


struct ContentView: View {
    
    @ObservedObject var keyStates: KeyboardState
    @State private var isGroupBoxVisible = true
    //var chords = Chords()
    
    @EnvironmentObject var midiManager: ObservableMIDIManager
    @EnvironmentObject var midiHelper: MIDIHelper
   
    @Binding var midiInSelectedID: MIDIIdentifier?
    @Binding var midiInSelectedDisplayName: String?
    
    @Binding var midiOutSelectedID: MIDIIdentifier?
    @Binding var midiOutSelectedDisplayName: String?
    
    /*
    init(_ midiHelper: MIDIHelper){
        self.midiHelper = midiHelper
        self.keyStates = midiHelper.keyStates
    }
    private var infoView: some View {
        Text(
            """
            This example demonstrates maintaining menus with MIDI endpoints in the system, allowing a single selection for each menu.
            
            Refer to this example's README.md file for important information.
            """
        )
        .font(.system(size: 14))
    }
    */
    
    private var midiInConnectionView: some View {
        GroupBox(label: Text("MIDI In Connection")) {
            MIDIOutputsPicker(
                title: "MIDI In",
                selectionID: $midiInSelectedID,
                selectionDisplayName: $midiInSelectedDisplayName,
                showIcons: true,
                hideOwned: false
            )
            .updatingInputConnection(withTag: MIDIHelper.Tags.midiIn)
            .padding([.leading, .trailing], 60)
            
            Toggle(
                "Filter Active Sensing and Clock",
                isOn: $midiHelper.filterActiveSensingAndClock
            )
        }
    }
    
    private var eventLogView: some View {
        GroupBox(label: Text("Received Events")) {
            let events = midiHelper.receivedEvents.reversed()
            
            // Since MIDIEvent doesn't conform to Identifiable (and won't ever), in a List or
            // ForEach we need to either use an array index or a wrap MIDIEvent in a custom
            // type that does conform to Identifiable. It's really up to your use case.
            // Usually application interaction is driven by MIDI events and we aren't literally
            // logging events, but this is for diagnostic purposes here.
            List(events.indices, id: \.self) { index in
                Text(events[index].description)
                    .foregroundColor(color(for: events[index]))
            }
            .frame(minHeight: 100)
        }
    }
    
    private var virtualEndpointsView: some View {
        GroupBox(label: Text("Virtual Endpoints")) {
            HStack {
                Button("Create Test Virtual Endpoints") {
                    midiHelper.createVirtualEndpoints()
                }
                .disabled(midiHelper.virtualsExist)
                
                Button("Destroy Test Virtual Endpoints") {
                    midiHelper.destroyVirtualInputs()
                }
                .disabled(!midiHelper.virtualsExist)
            }
            .frame(maxWidth: .infinity)
            
            HStack {
                Button("Send Note On C3") {
                    sendToVirtuals(.noteOn(60, velocity: .midi1(UInt7.random(in: 20 ... 127)), channel: 0))
                }
                
                Button("Send Note Off C3") {
                    sendToVirtuals(.noteOff(60, velocity: .midi1(0), channel: 0))
                }
                
                Button("Send CC1") {
                    sendToVirtuals(.cc(1, value: .midi1(UInt7.random()), channel: 0))
                }
            }
            .frame(maxWidth: .infinity)
            .disabled(!midiHelper.virtualsExist)
        }
    }
    
    private var midiOutConnectionView: some View {
        GroupBox(label: Text("MIDI Out Connection")) {
            MIDIInputsPicker(
                title: "MIDI Out",
                selectionID: $midiOutSelectedID,
                selectionDisplayName: $midiOutSelectedDisplayName,
                showIcons: true,
                hideOwned: false
            )
            .updatingOutputConnection(withTag: MIDIHelper.Tags.midiOut)
            .padding([.leading, .trailing], 60)
            
            HStack {
                Button("Send Note On C3") {
                    sendToConnection(.noteOn(60, velocity: .midi1(UInt7.random(in: 20 ... 127)), channel: 0))
                }
                
                Button("Send Note Off C3") {
                    sendToConnection(.noteOff(60, velocity: .midi1(0), channel: 0))
                }
                Button("Send CC1") {
                    sendToConnection(.cc(1, value: .midi1(UInt7.random()), channel: 0))
                }
            }
            .disabled(isMIDIOutDisabled)
        }
    }
    
    
    var body: some View {
        
        HStack{
            
            
            GroupBox{
                midiInConnectionView
                    .padding(5)
            }
            GroupBox{
                midiOutConnectionView
                    .padding(5)
            }
            GroupBox{
                virtualEndpointsView
                    .padding(5)
            }
        }
        .frame(width: 1000,height: 50)
        .padding(20)
                
            
            
        
        VStack{
            
            Toggle("Show MIDI Events", isOn: $isGroupBoxVisible).font(.title)
            //.padding()
            if isGroupBoxVisible {
                GroupBox(label: Text("MIDI Events")) {
                    eventLogView
                        .multilineTextAlignment(.center)
                        .lineLimit(nil)
                        //.padding()
                        .frame(width: 1000, height: 310)
						
                }
				.cornerRadius(25)
				.padding(20)
				.shadow(color: Color.black, radius: 5, x: 5, y: 5)
            }
            
            
            ZStack{
                
                GroupBox{
                    PianoView(midiHelper)
                        .scaleEffect(0.2)
                        .frame(width: 1000, height: 100)
                    
                }
				
            }
			.cornerRadius(25)
			.padding(20)
			.shadow(color: Color.black, radius: 5, x: 5, y: 5)
            
        }
        HStack{
            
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
			/*
                GroupBox{
                    Text("Chord Detected").foregroundColor(.red)
					Text(midiHelper.keyStates.chords.getChordName(midiHelper.getArrayNotesOn()))
                }
            */
        }
        .frame(minWidth: 1000)
		
			.cornerRadius(25)
			.padding(20)
			.shadow(color: Color.black, radius: 5, x: 5, y: 5)

		
        
    }
}

extension ContentView {
    private var isMIDIOutDisabled: Bool {
        midiOutSelectedID == .invalidMIDIIdentifier ||
        midiOutSelectedID == nil
    }
    
    private func sendToConnection(_ event: MIDIEvent) {
        try? midiHelper.midiOutputConnection?.send(event: event)
    }
    
    private func sendToVirtuals(_ event: MIDIEvent) {
        try? midiHelper.midiTestOut1?.send(event: event)
        
    }
    
    private func color(for event: MIDIEvent) -> Color? {
        switch event {
        case .noteOn: return .green
        case .noteOff: return .red
        case .cc: return .orange
		case .pressure: return .blue
		case .notePressure: return .teal
        default: return nil
        }
    }
}
/*
extension MIDIIdentifier: RawRepresentable {
    public typealias RawValue = Int
    
    public init?(rawValue: RawValue) {
        self = Self(rawValue)
    }
    
    public var rawValue: RawValue {
        Int(self)
    }
}*/

extension UInt7 {
    public static func random() -> Self {
        UInt7(UInt.random(in: 0 ... 127))
    }
    
    public static func random(in range: ClosedRange<Self>) -> Self {
        let lb = UInt(range.lowerBound)
        let ub = UInt(range.upperBound)
        return UInt7(UInt.random(in: lb ... ub))
    }
}

             

        


