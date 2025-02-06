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


class MIDIHelper{
    
    
    var midiManager: ObservableMIDIManager
    let inputTag = "Listener"
    var keyStates = KeyboardState()
    var keyState = Array(repeating: false, count: 120)
    var chord: Array<Int> = []
    var devices = [String]()
    
    public init(_ midiManager: ObservableMIDIManager) {
        self.midiManager = midiManager
        
        
        do {
            try midiManager.start()
            
            try midiManager.addOutputConnection(to: .allInputs, tag: "modwave module")
            try midiManager.addInputConnection(to: .allOutputs, tag: inputTag,
                                               receiver: .events { [weak self] events, timeStamp, source in
                // Note: this handler will be called on a background thread so be
                // sure to call anything that may result in UI updates on the main thread
                DispatchQueue.main.async {
                    events.forEach { self?.received(midiEvent: $0) }
                }
            }
            )
            } catch {
                print("MIDI Setup Error:", error)
        }
        devices = getMIDIDeviceList()
        print(devices)
        connectTo("modwave module")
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
            guard let conn = midiManager.managedOutputConnections["modwave module"] else{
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
            guard let conn = midiManager.managedOutputConnections["modwave module"] else{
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
            guard let conn = midiManager.managedOutputConnections["modwave module"] else{
                print("Could not create connection to send MIDIEvent" + " \(midiEvent)")
                return
            }
            try conn.send(event: midiEvent)
        }
        catch{
            print(error)
        }
    }
   
    private func received(midiEvent: MIDIEvent) {
        
        switch midiEvent {
            
        case .noteOn(let payload):
            print("\nNote On:", payload.note, payload.velocity, payload.channel)
            //print("Check status \(keyStates.getStatus(payload.note.number))")
            keyStates.setStatus(payload.note.number, status: true)
            //print("Check status \(keyStates.getStatus(payload.note.number))")
            //print(keyStates.getOnOffStatusAll())
            print(keyStates.getStatusString(payload.note.number))
            updateChord()
            sendMIDIOn(payload.note.number)
        case .noteOff(let payload):
            print("\nNote Off:", payload.note, payload.velocity, payload.channel)
            //print("Check status \(keyStates.getStatus(payload.note.number))")
            keyStates.setStatus(payload.note.number, status: false)
            print("Check status \(keyStates.getStatus(payload.note.number))")
            //print(keyStates.getOnOffStatusAll())
            print(keyStates.getStatusString(payload.note.number))
            updateChord()
            sendMIDIOff(payload.note.number)
        case .cc(let payload):
            print("CC:", payload.controller, payload.value, payload.channel)
            sendMIDIEvent(midiEvent)
        case .programChange:
            print("Program Change forwarded.")
            //print("Program Change:", payload.program, payload.channel)
            sendMIDIEvent(midiEvent)
        // etc...
            
        default:
            break
        }
    }
}

extension MIDIHelper {
    enum Tags {
        static let midiIn = "SelectedInputConnection"
        static let midiOut = "SelectedOutputConnection"
        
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


