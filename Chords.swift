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
   // mutating func transposeChord(_ inc: Int){
   //     for i in 0..<notes.count{
    //        notes[i] += inc
            
     //   }
        
   // }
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
        print("In Chords.init()")
        var octave = 0
        for _ in 0..<9{
            for i in 0..<12{
                // Major Triads & Inversion
                allChords.append(Chord(name: notesDef[i] + "maj", notes: [0+i+octave,4+i+octave,7+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "maj/\(scale[(i) + 4])" , notes: [4+i+octave,7+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "maj/\(scale[(i) + 7])", notes: [7+i+octave,12+i+octave,16+i+octave]))
                
                // Augmented Major Triads
                allChords.append(Chord(name: notesDef[i] + "aug", notes: [0+i+octave,4+i+octave,8+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "aug/\(scale[(i) + 4])" , notes: [4+i+octave,8+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "aug/\(scale[(i) + 8])", notes: [8+i+octave,12+i+octave,16+i+octave]))
                
                
                
                //Minor Triads & Inversions
                allChords.append(Chord(name: notesDef[i] + "m", notes: [0+i+octave,3+i+octave,7+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "m/\(scale[(i) + 3])", notes: [3+i+octave,7+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "m/\(scale[(i) + 7])", notes: [7+i+octave,12+i+octave,15+i+octave]))
                
                // Minor Diminished & Inversions
                allChords.append(Chord(name: notesDef[i] + "º", notes: [0+i+octave,3+i+octave,6+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "º/\(scale[(i) + 3])" , notes: [3+i+octave,6+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "º/\(scale[(i) + 6])", notes: [6+i+octave,12+i+octave,15+i+octave]))
                
                // Major Dominant 7th (11th key)
                allChords.append(Chord(name: notesDef[i] + "dom7", notes: [0+i+octave,4+i+octave,7+i+octave,10+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "dom7/\(scale[(i) + 4])", notes: [4+i+octave,7+i+octave,10+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "dom7/\(scale[(i) + 7])", notes: [7+i+octave,10+i+octave,12+i+octave,16+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "dom7/\(scale[(i) + 10])", notes: [10+i+octave,12+i+octave,16+i+octave,19+i+octave]))
                
                // Major 7th (12th key)
                allChords.append( Chord(name: notesDef[i] + "maj7",  notes: [0+i+octave,4+i+octave,7+i+octave,11+i+octave]))
                allChords.append( Chord(name: notesDef[i] + "maj7/\(scale[(i) + 4])",  notes: [4+i+octave,7+i+octave,11+i+octave,12+i+octave]))
                allChords.append( Chord(name: notesDef[i] + "maj7/\(scale[(i) + 7])",  notes: [7+i+octave,11+i+octave,12+i+octave,16+i+octave]))
                allChords.append( Chord(name: notesDef[i] + "maj7/\(scale[(i) + 11])",  notes: [11+i+octave,12+i+octave,16+i+octave,19+i+octave]))
                
                // Minor 7th (11th key)
                allChords.append(Chord(name: notesDef[i] + "m7", notes: [0+i+octave,3+i+octave,7+i+octave,10+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "m7/\(scale[(i) + 3])", notes: [3+i+octave,7+i+octave,10+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "m7/\(scale[(i) + 7])", notes: [7+i+octave,10+i+octave,12+i+octave,15+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "m7/\(scale[(i) + 10])", notes: [10+i+octave,12+i+octave,15+i+octave,19+i+octave]))
                
                /* Until I can figure it out*/
                /*
                // Half Diminished 7th
                allChords.append(Chord(name: notesDef[i] + "ø7", notes: [0+i+octave,3+i+octave,6+i+octave,10+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "ø7/\(scale[(i) + 3])", notes: [3+i+octave,6+i+octave,10+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "ø7/\(scale[(i) + 6])", notes: [6+i+octave,10+i+octave,12+i+octave,15+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "ø7/\(scale[(i) + 10])", notes: [10+i+octave,12+i+octave,15+i+octave,18+i+octave]))
                
                // Full Diminished 7th
                allChords.append(Chord(name: notesDef[i] + "º7", notes: [0+i+octave,3+i+octave,6+i+octave,9+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "º7/\(scale[(i) + 3])", notes: [3+i+octave,6+i+octave,9+i+octave,12+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "º7/\(scale[(i) + 6])", notes: [6+i+octave,9+i+octave,12+i+octave,15+i+octave]))
                allChords.append(Chord(name: notesDef[i] + "º7/\(scale[(i) + 9])", notes: [9+i+octave,12+i+octave,15+i+octave,18+i+octave]))
                 */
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
        var duplicates: Array<Chord> = []
        for chord in allChords{
            if chord.isEqual(temp){
                //speech.speak(AVSpeechUtterance(string: chord.name))
                duplicates.append(chord)
            }
        }
        if duplicates.count == 1{
            return duplicates[0].name
        }else{
            print(duplicates)
        }
        
        
        return "___"
    }
}
