//
//  MIDIHelper.swift
//  Listener
//
//  Created by Stephen Rowe on 12/10/24.
//

import Foundation
import MIDIKit
import SwiftUI

import CoreMIDI


class MIDIHelper: ObservableObject{
    
    
    //var midiManager: ObservableMIDIManager?
    let inputTag = "Listen"
    @Published
    var keyStates = KeyboardState()
    //var keyState = Array(repeating: false, count: 120)
    @Published
    var chord: Array<Int> = []
    var devices = [String]()
    
    weak var midiManager: ObservableMIDIManager?
    
    @Published
    public private(set) var receivedEvents: [MIDIEvent] = []
    
    @Published
    public var filterActiveSensingAndClock = false
    
    public init() { }
    
    public func setup(midiManager: ObservableMIDIManager) {
        self.midiManager = midiManager
        
        // update a local `@Published` property in response to when
        // MIDI devices/endpoints change in system
        midiManager.notificationHandler = { [weak self] notif, _ in
            switch notif {
            case .added, .removed, .propertyChanged:
                self?.updateVirtualsExist()
            default:
                break
            }
            print("Notification Handler Called")
        }
        
        do {
            print("Starting MIDI services.")
            try midiManager.start()
        } catch {
            print("Error starting MIDI services:", error.localizedDescription)
        }
        
        do {
            try midiManager.addInputConnection(
                to: .allOutputs,
                tag: Tags.midiIn,
                receiver: .events { [weak self] events, timeStamp, source in
                    self?.received(midiEvent: events)
                }
            )
            
            try midiManager.addOutputConnection(
                to: .allInputs,
                tag: Tags.midiOut
            )
        } catch {
            print("Error creating MIDI connections:", error.localizedDescription)
        }
    }
    
    public func connectTo(_ to: String){
        
        print(to)
        
    }
    
    public func clear(){
        for index in 0..<keyStates.keyState.count{
            if keyStates.keyState[index] == true {
                sendMIDIOff(UInt7(index))
                
            }
        }
    }
    
    
    public func getArrayNotesOn() -> Array<Int>{
        var notesOn: Array<Int> = []
        for index in 0..<keyStates.keyState.count{
            if keyStates.keyState[index] == true{
                notesOn.append(index)
            }
        }
        
        return notesOn
        
        
    }
    public func updateChord(){
        chord = getArrayNotesOn()
    }
    
    private func getMIDIDeviceList() -> [String] {
        var deviceNames = [String]()
        
        let numberOfDevices = MIDIGetNumberOfDevices()
        for index in 0..<numberOfDevices {
            let device = MIDIGetDevice(index)
            var name: Unmanaged<CFString>?
            MIDIObjectGetStringProperty(device, kMIDIPropertyName, &name)
            if let name = name {
                deviceNames.append(name.takeUnretainedValue() as String)
            }
        }
        return deviceNames
    }
    
    func toggleNote(_ note: UInt7){
        if keyStates.getStatus(note){
            sendMIDIOff(note)
            
        } else {
            sendMIDIOn(note)
            
        }
    }
    public func getNoteState(_ note: UInt7) -> Bool{
        return keyStates.keyState[Int(note)]
    }
    
    func sendMIDIOn(_ note: UInt7) -> Void{
        do{
            guard let conn = midiManager?.managedOutputConnections["modwave module"] else{
                print("Could connect to a managedOutputConnection")
                return
            }
            try conn.send(event: .noteOn( note, velocity: .midi1(127), channel: 0x0))
        }
        catch{
            print(error)
        }
        keyStates.setStatus(note, status: true)
    }
    
    func sendMIDIOff(_ note: UInt7) -> Void{
        do{
            guard let conn = midiManager?.managedOutputConnections["modwave module"] else{
                print("Could not create connection to send noteoff")
                return
            }
            try conn.send(event: .noteOff(note, velocity: .midi1(0), channel: 0x0))
        }
        catch{
            print(error)
        }
        keyStates.setStatus(note, status: false)
    }
    
    func sendMIDIEvent(_ midiEvent: MIDIEvent){
        do{
            guard let conn = midiManager?.managedOutputConnections["modwave module"] else{
                print("Could not create connection to send MIDIEvent" + " \(midiEvent)")
                return
            }
            try conn.send(event: midiEvent)
        }
        catch{
            print(error)
        }
    }
   
    private func received(midiEvent: [MIDIEvent])  {
        for event in midiEvent {
            
            switch event {
                
            case .noteOn(let payload):
                print("\nNote On:", payload.note, payload.velocity, payload.channel)
                keyStates.setStatus(payload.note.number, status: true)
                print(keyStates.getStatusString(payload.note.number))
                updateChord()
                sendMIDIOn(payload.note.number)
            case .noteOff(let payload):
                print("\nNote Off:", payload.note, payload.velocity, payload.channel)
                keyStates.setStatus(payload.note.number, status: false)
                updateChord()
                sendMIDIOff(payload.note.number)
            case .cc(let payload):
                print("CC:", payload.controller, payload.value, payload.channel)
                sendMIDIEvent(event)
            case .programChange:
                print("Program Change forwarded.")
                //print("Program Change:", payload.program, payload.channel)
                sendMIDIEvent(event)
                // etc...
                
            default:
                break
            }
        }
    }
    
    
    
    
    /* MARK: Common Event Receiver
    
    func received(events: [MIDIEvent]) {
        let events = filterActiveSensingAndClock
            ? events.filter(sysRealTime: .dropTypes([.activeSensing, .timingClock]))
            : events
        
        // must update properties that result in UI changes on main thread
        DispatchQueue.main.async {
            self.receivedEvents.append(contentsOf: events)
        }
    }
    */
    // MARK: - MIDI Input Connection
    
    public var midiInputConnection: MIDIInputConnection? {
        midiManager?.managedInputConnections[Tags.midiIn]
    }
    
    // MARK: - MIDI Output Connection
    
    public var midiOutputConnection: MIDIOutputConnection? {
        midiManager?.managedOutputConnections[Tags.midiOut]
    }
    
    // MARK: - Test Virtual Endpoints
    
    public var midiTestIn1: MIDIInput? {
        midiManager?.managedInputs[Tags.midiTestIn1]
    }
    
    public var midiTestIn2: MIDIInput? {
        midiManager?.managedInputs[Tags.midiTestIn2]
    }
    
    public var midiTestOut1: MIDIOutput? {
        midiManager?.managedOutputs[Tags.midiTestOut1]
    }
    
    public var midiTestOut2: MIDIOutput? {
        midiManager?.managedOutputs[Tags.midiTestOut2]
    }
    
    public func createVirtualEndpoints() {
        /*
        do {
            try midiManager?.addInput(
                name: "Test In 1",
                tag: Tags.midiTestIn1,
                uniqueID: .userDefaultsManaged(key: Tags.midiTestIn1),
                receiver: .events { [weak self] events, timeStamp, source in
                    self.received(events: events)
                }
            )
            
            try midiManager?.addInput(
                name: "Test In 2",
                tag: Tags.midiTestIn2,
                uniqueID: .userDefaultsManaged(key: Tags.midiTestIn2),
                receiver: .events { [weak self] events, timeStamp, source in
                    self.received(events: events)
                }
            )
            
            try midiManager?.addOutput(
                name: "Test Out 1",
                tag: Tags.midiTestOut1,
                uniqueID: .userDefaultsManaged(key: Tags.midiTestOut1)
            )
            
            try midiManager?.addOutput(
                name: "Test Out 2",
                tag: Tags.midiTestOut2,
                uniqueID: .userDefaultsManaged(key: Tags.midiTestOut2)
            )
        } catch {
            print(error)
        }
         */
    }
    
    public func destroyVirtualInputs() {
        midiManager?.remove(.input, .all)
        midiManager?.remove(.output, .all)
    }
    
    @Published
    public private(set) var virtualsExist: Bool = false
    
    private func updateVirtualsExist() {
        virtualsExist =
            midiTestIn1 != nil &&
            midiTestIn2 != nil &&
            midiTestOut1 != nil &&
            midiTestOut2 != nil
    }
}

extension MIDIHelper {
    enum Tags {
        static let midiIn = "KeyLab mkII 88"
        static let midiOut = "modwave module"
        
        static let midiTestIn1 = "TestIn1"
        static let midiTestIn2 = "TestIn2"
        static let midiTestOut1 = "TestOut1"
        static let midiTestOut2 = "TestOut2"
    }
    
    enum PrefKeys {
        static let midiInID = "SelectedMIDIInID"
        static let midiInDisplayName = "SelectedMIDIInDisplayName"
        
        static let midiOutID = "SelectedMIDIOutID"
        static let midiOutDisplayName = "SelectedMIDIOutDisplayName"
    }
    
    enum Defaults {
        static let selectedDisplayName = "None"
    }
}


