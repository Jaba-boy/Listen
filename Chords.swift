//
//  Chords.swift
//  Listener
//
//  Created by Stephen Rowe on 12/15/24.
//

import Foundation
import SwiftUI
import AVFoundation


let notesDef: Array<String> = ["C","C#","D","D#","E","F","F#","G","G#","A","A#","B"]
let scale = notesDef + notesDef + notesDef + notesDef + notesDef + notesDef + notesDef + notesDef + notesDef + notesDef


    


struct Chord{
    var name: String = ""
    var notes: Array<Int> = []
    
    
    init(name: String, notes: [Int]){
        self.name = name
        self.notes = notes.sorted()
        
    }
    func getChordString() -> String{
        var chord = String()
        for note in notes{
            chord += scale[note]
            chord += " "
        }
        chord.removeLast()
        return chord
    }
    mutating func transposeChord(_ inc: Int){
        for i in 0..<notes.count{
            notes[i] += inc
            
        }
        
    }
    func isEqual(_ triad: Array<Int>) -> Bool{
        if notes == triad.sorted(){
            return true
        }
        return false
    }
}

struct Chords{
    let speech = AVSpeechSynthesizer()
    
    var allChords: Array<Chord> = []
    
    init () {
        
        var octave = 24
        for _ in 0..<8{
            for i in 0..<12{
                allChords.append(Chord(name: notesDef[i%12] + " major", notes: [0+i+octave,4+i+octave,7+i+octave]))
                allChords.append(Chord(name: notesDef[i%12] + " major second inversion", notes: [4+i+octave,7+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i%12] + " major third inversion", notes: [7+i+octave,12+i+octave,16+i+octave]))
                
                allChords.append(Chord(name: notesDef[i%12] + " minor", notes: [0+i+octave,3+i+octave,7+i+octave]))
                allChords.append(Chord(name: notesDef[i%12] + " minor second inversion", notes: [3+i+octave,7+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i%12] + " minor third inversion", notes: [7+i+octave,12+i+octave,15+i+octave]))
                
                allChords.append(Chord(name: notesDef[i%12] + " dominant 7th", notes: [0+i+octave,4+i+octave,7+i+octave,10+i+octave]))
                allChords.append(Chord(name: notesDef[i%12] + " dominant 7th second inversion", notes: [4+i+octave,7+i+octave,10+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i%12] + " dominant 7th third inversion", notes: [7+i+octave,10+i+octave,12+i+octave,16+i+octave]))
                allChords.append(Chord(name: notesDef[i%12] + " dominant 7th fourth inversion", notes: [10+i+octave,12+i+octave,16+i+octave,19+i+octave]))
                
                allChords.append( Chord(name: notesDef[i%12] + " natural 7th",  notes: [0+i+octave,4+i+octave,7+i+octave,11+i+octave]))
                allChords.append( Chord(name: notesDef[i%12] + " natural 7th second inversion",  notes: [4+i+octave,7+i+octave,11+i+octave,12+i+octave]))
                allChords.append( Chord(name: notesDef[i%12] + " natural 7th third inversion",  notes: [7+i+octave,11+i+octave,12+i+octave,16+i+octave]))
                allChords.append( Chord(name: notesDef[i%12] + " natural 7th fourth inversion",  notes: [11+i+octave,12+i+octave,16+i+octave,19+i+octave]))
            }
            octave += 12
        }/*
        let file = "chords.txt" //this is the file. we will write to and read from it
        for chord in allChords{
            
            
            let chordData = "Chord - \(chord.name) midinotes \(chord.notes)"
            
            
            if let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
                
                let fileURL = dir.appendingPathComponent(file)
                
                //writing
                do {
                    try chordData.write(to: fileURL, atomically: false, encoding: .utf8)
                }
                catch {print("Error !")}
                
                
            }
        }*/
    }
    
    func getChordName(_ notes: Array<Int>) -> String{
        let temp = notes
        for chord in allChords{
            if chord.isEqual(temp){
                //speech.speak(AVSpeechUtterance(string: chord.name))
                return chord.name
            }
        }
        print(temp)
        return "___"
    }
}
