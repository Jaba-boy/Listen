//
//  KeybooardState.swift
//  Listener
//
//  Created by Stephen Rowe on 12/10/24.
//

import Foundation
import MIDIKitIO

typealias MIDINumber = UInt7
typealias MIDIStateArray = Array<Bool>
import SwiftUI



class KeyboardState: ObservableObject{
    
    
    public var keyState: MIDIStateArray
    var arrayOnOff: String = ""
    var midinotes: Array<(String,Int)> = []
    
    
    
    init(){
        keyState = Array(repeating: false, count: 120)
        var runningCount = 0
        let notes = ["C","C#","D","D#","E","F","F#","G","G#","A","A#","B"]
        
        for octave in -2..<8{
            for index in 0..<12 {
                
                midinotes.append((notes[index],octave))
                
            }
            
            runningCount += 12
            
        }
        
        
    }
    
    public var debugOut = false
    
    var notesStateString: String {
            get {
                return getOnOffStatusAll()
            }
        }
    
    
    public func getStatus(_ midinum: MIDINumber) -> Bool{
        if midinum >= 0 && midinum < 120{
            if debugOut {
                print("Key \(midinum) status \(keyState[Int(midinum)])")
            }
            return keyState[Int(midinum)]
            
        } else{
            print("Invalid Midinote \(midinum)")
        }
        
        return false
    }
    
    public func getNoteName(_ midinum: MIDINumber) ->String{
        if midinum >= 0 && midinum < 120{
            let note = midinotes[Int(midinum)]
            return "\(note.0)\(note.1)"
        }else{
            return "Midi Number out of rang: \(midinum)"
        }
        //return ""
    }
    
    public func getNotesOn() -> String{
        //var arrayOn: [String] = []
        var retString = "[   "
        for i in 0..<keyState.count{
            if keyState[i]{
                retString += getNoteName(UInt7(i)) + "   "
                
            }
        }
        return retString + "]"
    }
    
    public func getStatusString(_ midinum: MIDINumber) -> String {
        if midinum >= 0 && midinum < 120{
            let name = midinotes[Int(midinum)]
            let string = name.0 + "\(name.1)"
            //return String( "Note \(string) Key \(midinum) \(keyState[Int(midinum)] )")
            return "Note \(string) Key \(midinum) \(keyState[Int(midinum)] )"
        }else {
            print("Invalid midinote \(midinum)")
        }
        return "Invalid Midinote \(midinum)"
    }
    
    
    
    public func getOnOffStatusAll() -> String {
        var stringAll = ""
        for note in keyState {
            if note == true {
                stringAll += "_"
            }
            else{
                stringAll += "|"
            }
        }
        return stringAll
        
    }
    
    public func setStatus(_ midinum: MIDINumber, status: Bool) {
        if midinum >= 0 {
            if debugOut {
                print("Key \(midinum) set to \(status)")
            }
            if midinum < 120{
                keyState[Int(midinum)] = status
            }
            else{
                print("MIDI Number \(midinum) out of range")
            }
        }
    }
    
}
