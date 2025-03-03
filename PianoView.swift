//
//  PianoView.swift
//  Listener
//
//  Created by Stephen Rowe on 12/20/24.
//

import Foundation
import SwiftUI
import MIDIKitCore



struct PianoView: View{
    var midiHelper: MIDIHelper
    
    @ObservedObject var keyboardState: KeyboardState
    //var keyState = Array<Bool>(repeating: false, count: 120)
    public var keyState = [Bool]()
    
    init(_ helper: MIDIHelper){
        self.midiHelper = helper
        keyboardState = midiHelper.keyStates
		keyState = midiHelper.keyStates.keyStates
        
    }
    
    var crack = 5.0
        
    var body: some View {
        ZStack(alignment: .topLeading) {
            Group{
                // First Group /no offset
                
                FirstWhitePianoKey( 21).onTapGesture {  //A -1   /Two Keys
                    midiHelper.toggleNote(21)
                    //keyboardState.keyState[21] = true
                }
                .offset(x: 0, y: 0)
                .foregroundColor(keyState[21] ? .teal : .white)
                
                
                BlackPianoKey(22).onTapGesture {    //A# -1
                    midiHelper.toggleNote(22)
                }
                .foregroundColor(keyState[22] ? .teal : .black)
                .offset(x: 73.0 + crack, y: 0)
                
                
                
                WhiteBEPianoKey(23).onTapGesture {  //B -1  Four Keys
                    midiHelper.toggleNote(23)
                }
                .offset(x: 90 + crack, y: 0)
                .foregroundColor(keyState[23] ? .teal : .white)
                
                WhiteCFPianoKey(24).onTapGesture {  //C 0
                    midiHelper.toggleNote(24)
                }
                .offset(x: 185 + crack,y: 0)
                .foregroundColor(keyState[24] ? .teal : .white)
                
                
                
                BlackPianoKey(25).onTapGesture {    //C# 0  Six Keys
                    midiHelper.toggleNote(25)
                }
                .offset(x: 243 + crack,y: 0)
                .foregroundColor(keyState[25] ? .teal : .black)
                
                WhiteDPianoKey(26).onTapGesture {   //D 0
                    midiHelper.toggleNote(26)
                }
                .offset(x: 280 + crack,y: 0)
                .foregroundColor(keyState[26] ? .teal : .white)
                
                
                
                BlackPianoKey(27).onTapGesture {    //D# 0  Eight Keys
                    midiHelper.toggleNote(27)
                }
                .offset(x: 357  + crack,y: 0)
                .foregroundColor(keyState[27] ? .teal : .black)
                
                WhiteBEPianoKey(28).onTapGesture {  //E 0
                    midiHelper.toggleNote(28)
                }
                .offset(x: 375 + crack,y: 0)
                .foregroundColor(keyState[28] ? .teal : .white)
                
                
                
                WhiteCFPianoKey(29).onTapGesture {  //F 0  Ten Keys
                    midiHelper.toggleNote(29)
                }
                .offset(x: 470 + crack,y: 0)
                .foregroundColor(keyState[29] ? .teal : .white)
                
                BlackPianoKey(30).onTapGesture {    //F# 0
                    midiHelper.toggleNote(30)
                }
                .offset(x: 528 + crack,y: 0)
                .foregroundColor(keyState[30] ? .teal : .black)
            }
            Group{
                //Group continued no offset
                
                
                WhiteGPianoKey(31).onTapGesture {   //G 0  Two Keys
                    midiHelper.toggleNote(31)
                }
                .offset(x: 565 + crack ,y: 0)
                .foregroundColor(keyState[31] ? .teal : .white)
                
                BlackPianoKey(32).onTapGesture {    //G# 0
                    midiHelper.toggleNote(32)
                }
                .offset(x: 635 + crack,y: 0)
                .foregroundColor(keyState[32] ? .teal : .black)
                
                
                
                WhiteAPianoKey(33).onTapGesture {   //A 0  Four Keys
                    midiHelper.toggleNote(33)
                }
                .offset(x: 660 + crack,y: 0)
                .foregroundColor(keyState[33] ? .teal : .white)
                
                BlackPianoKey(34).onTapGesture {    //A# 0
                    midiHelper.toggleNote(34)
                }
                .foregroundColor(keyState[34] ? .teal : .black)
                .offset(x: 737.0 + crack, y: 0)
                
                
                WhiteBEPianoKey(35).onTapGesture {  //B 0  Fifth Key
                    midiHelper.toggleNote(35)
                }
                .offset(x: 755 + crack, y: 0)
                .foregroundColor(keyState[35] ? .teal : .white)
                
            }
            
            
            
            // Next Octave starting @ C 1
           
            Group{
                // Group 660
                
                WhiteCFPianoKey(36).onTapGesture {  //C 1  Two Keys
                    midiHelper.toggleNote(36)
                }
                .offset(x: 185 + crack,y: 0)
                .foregroundColor(keyState[36] ? .teal : .white)
                
                BlackPianoKey(37).onTapGesture {    //C# 1
                    midiHelper.toggleNote(37)
                }
                .offset(x: 243 + crack,y: 0)
                .foregroundColor(keyState[37] ? .teal : .black)
                
                
                
                WhiteDPianoKey(38).onTapGesture {   //D 1  Four Keys
                    midiHelper.toggleNote(38)
                }
                .offset(x: 280 + crack,y: 0)
                .foregroundColor(keyState[38] ? .teal : .white)
                
                BlackPianoKey(39).onTapGesture {    //D# 1
                    midiHelper.toggleNote(39)
                }
                .offset(x: 357  + crack,y: 0)
                .foregroundColor(keyState[39] ? .teal : .black)
                
                
                
                WhiteBEPianoKey(40).onTapGesture {  //E 1  Six Keys
                    midiHelper.toggleNote(40)
                }
                .offset(x: 375 + crack,y: 0)
                .foregroundColor(keyState[40] ? .teal : .white)
                
                WhiteCFPianoKey(41).onTapGesture {  //F 1
                    midiHelper.toggleNote(41)
                }
                .offset(x: 470 + crack,y: 0)
                .foregroundColor(keyState[41] ? .teal : .white)
                
                
                
                BlackPianoKey(42).onTapGesture {    //F# 1 Eight Keys
                    midiHelper.toggleNote(42)
                }
                .offset(x: 528 + crack,y: 0)
                .foregroundColor(keyState[42] ? .teal : .black)
                
                WhiteGPianoKey(43).onTapGesture {   //G 1
                    midiHelper.toggleNote(43)
                }
                .offset(x: 565 + crack ,y: 0)
                .foregroundColor(keyState[43] ? .teal : .white)
                
                
                
                BlackPianoKey(44).onTapGesture {    //G# 1  Ten Keys
                    midiHelper.toggleNote(44)
                }
                .offset(x: 635 + crack,y: 0)
                .foregroundColor(keyState[44] ? .teal : .black)
                
                WhiteAPianoKey(45).onTapGesture {   //A 1
                    midiHelper.toggleNote(45)
                }
                .offset(x: 660 + crack,y: 0)
                .foregroundColor(keyState[45] ? .teal : .white)
                
                
            }
            .offset(x: 660 + crack,y: 0)
            
            
            
            // Octave 2
            Group{
                //Group 1325
                
                
                //Adjust these two
                BlackPianoKey(46).onTapGesture {    //A# 1  Two Keys
                    midiHelper.toggleNote(46)
                }
                .foregroundColor(keyState[46] ? .teal : .black)
                .offset(x: 73.0 + crack, y: 0)
                
                WhiteBEPianoKey(47).onTapGesture {  //B 1
                    midiHelper.toggleNote(47)
                }
                .offset(x: 90 + crack, y: 0)
                .foregroundColor(keyState[47] ? .teal : .white)
                
                
                
                WhiteCFPianoKey(48).onTapGesture {  //C 2  Four Keys
                    midiHelper.toggleNote(48)
                }
                .offset(x: 185 + crack,y: 0)
                .foregroundColor(keyState[48] ? .teal : .white)
                
                BlackPianoKey(49).onTapGesture {    //C# 2
                    midiHelper.toggleNote(49)
                }
                .offset(x: 243 + crack,y: 0)
                .foregroundColor(keyState[49] ? .teal : .black)
                
                
                
                WhiteDPianoKey(50).onTapGesture {   //D 2  Six Keys
                    midiHelper.toggleNote(50)
                }
                .offset(x: 280 + crack,y: 0)
                .foregroundColor(keyState[50] ? .teal : .white)
                
                BlackPianoKey(51).onTapGesture {    //D# 2
                    midiHelper.toggleNote(51)
                }
                .offset(x: 357  + crack,y: 0)
                .foregroundColor(keyState[51] ? .teal : .black)
                
                
                
                WhiteBEPianoKey(52).onTapGesture {  //E 2  Eight Keys
                    midiHelper.toggleNote(52)
                }
                .offset(x: 375 + crack,y: 0)
                .foregroundColor(keyState[52] ? .teal : .white)
                
                WhiteCFPianoKey(53).onTapGesture {  //F 2
                    midiHelper.toggleNote(53)
                }
                .offset(x: 470 + crack,y: 0)
                .foregroundColor(keyState[53] ? .teal : .white)
                
                
                
                BlackPianoKey(54).onTapGesture {    //F# 2  Ten Keys
                    midiHelper.toggleNote(54)
                }
                .offset(x: 528 + crack,y: 0)
                .foregroundColor(keyState[54] ? .teal : .black)
                
                WhiteGPianoKey(55).onTapGesture {   //G 2
                    midiHelper.toggleNote(55)
                }
                .offset(x: 565 + crack ,y: 0)
                .foregroundColor(keyState[55] ? .teal : .white)
                
                
            }
            .offset(x: 1325 + crack,y: 0)
            
            
            
            Group{
                // Ten Keys
                //Adjust these two
                BlackPianoKey(56).onTapGesture {    //G# 2  Two keys
                    midiHelper.toggleNote(56)
                }
                .offset(x: -30 + crack,y: 0)
                .foregroundColor(keyState[56] ? .teal : .black)
                
                WhiteAPianoKey(57).onTapGesture {   //A 2
                    midiHelper.toggleNote(57)
                }
                .offset(x: -5 + crack,y: 0)
                .foregroundColor(keyState[57] ? .teal : .white)
                
                
                
                
                
                BlackPianoKey(58).onTapGesture {    //A# 2  Four keys
                    midiHelper.toggleNote(58)
                }
                .foregroundColor(keyState[58] ? .teal : .black)
                .offset(x: 73.0 + crack, y: 0)
                
                WhiteBEPianoKey(59).onTapGesture {  //B 2
                    midiHelper.toggleNote(59)
                }
                .offset(x: 90 + crack, y: 0)
                .foregroundColor(keyState[59] ? .teal : .white)
                
                
                
                
                WhiteCFPianoKey(60).onTapGesture {  //C 3   Six keys
                    midiHelper.toggleNote(60)
                    
                }
                .offset(x: 185 + crack,y: 0)
                .foregroundColor(keyState[60] ? .teal : .white)
                
                BlackPianoKey(61).onTapGesture {    //C# 3
                    midiHelper.toggleNote(61)
                }
                .offset(x: 243 + crack,y: 0)
                .foregroundColor(keyState[61] ? .teal : .black)
                
                
                
                WhiteDPianoKey(62).onTapGesture {   //D 3  Eight Keys
                    midiHelper.toggleNote(62)
                }
                .offset(x: 280 + crack,y: 0)
                .foregroundColor(keyState[62] ? .teal : .white)
                
                BlackPianoKey(63).onTapGesture {    //D# 3
                    midiHelper.toggleNote(63)
                }
                .offset(x: 357  + crack,y: 0)
                .foregroundColor(keyState[63] ? .teal : .black)
                
                
                
                WhiteBEPianoKey(64).onTapGesture {  //E 3  Ten Keys
                    midiHelper.toggleNote(64)
                }
                .offset(x: 375 + crack,y: 0)
                .foregroundColor(keyState[64] ? .teal : .white)
                
                WhiteCFPianoKey(65).onTapGesture {  //F 3
                    midiHelper.toggleNote(65)
                }
                .offset(x: 470 + crack,y: 0)
                .foregroundColor(keyState[65] ? .teal : .white)
                
            }
            .offset(x: 1990 + crack,y: 0)
            
            
            Group{
                //Group 1990
                
                BlackPianoKey(66).onTapGesture {    //F# 3  Two Keys
                    midiHelper.toggleNote(66)
                }
                .offset(x: 528 + crack,y: 0)
                .foregroundColor(keyState[66] ? .teal : .black)
                
                WhiteGPianoKey(67).onTapGesture {   //G 3
                    midiHelper.toggleNote(67)
                }
                .offset(x: 565 + crack ,y: 0)
                .foregroundColor(keyState[67] ? .teal : .white)
                
                
                
                BlackPianoKey(68).onTapGesture {    //G# 3  Four Keys
                    midiHelper.toggleNote(68)
                }
                .offset(x: 635 + crack,y: 0)
                .foregroundColor(keyState[68] ? .teal : .black)
                
                WhiteAPianoKey(69).onTapGesture {   //A 3
                    midiHelper.toggleNote(69)
                }
                .offset(x: 660 + crack,y: 0)
                .foregroundColor(keyState[69] ? .teal : .white)
                
                
                
                BlackPianoKey(70).onTapGesture {    //A# 3  Six Keys
                    midiHelper.toggleNote(70)
                }
                .foregroundColor(keyState[70] ? .teal : .black)
                .offset(x: 737.0 + crack, y: 0)
                
                WhiteBEPianoKey(71).onTapGesture {  //B 3
                    midiHelper.toggleNote(71)
                }
                .offset(x: 755 + crack, y: 0)
                .foregroundColor(keyState[71] ? .teal : .white)
                
                
                
            }
            .offset(x: 1990 + crack,y: 0)
            
            
            
            // Octave 4
            Group{
                // Group 2655
                
                WhiteCFPianoKey(72).onTapGesture {  //C 4  Two Keys
                    midiHelper.toggleNote(72)
                }
                .offset(x: 185 + crack,y: 0)
                .foregroundColor(keyState[72] ? .teal : .white)
                
                BlackPianoKey(73).onTapGesture {    //C# 4
                    midiHelper.toggleNote(73)
                }
                .offset(x: 243 + crack,y: 0)
                .foregroundColor(keyState[73] ? .teal : .black)
                
                
                
                WhiteDPianoKey(74).onTapGesture {   //D 4 Four Keys
                    midiHelper.toggleNote(74)
                }
                .offset(x: 280 + crack,y: 0)
                .foregroundColor(keyState[74] ? .teal : .white)
                
                BlackPianoKey(75).onTapGesture {    //D# 4
                    midiHelper.toggleNote(75)
                }
                .offset(x: 357  + crack,y: 0)
                .foregroundColor(keyState[75] ? .teal : .black)
                
                
                
                WhiteBEPianoKey(76).onTapGesture {  //E 4  Six Keys
                    midiHelper.toggleNote(76)
                }
                .offset(x: 375 + crack,y: 0)
                .foregroundColor(keyState[76] ? .teal : .white)
                
                WhiteCFPianoKey(77).onTapGesture {  //F 4
                    midiHelper.toggleNote(77)
                }
                .offset(x: 470 + crack,y: 0)
                .foregroundColor(keyState[77] ? .teal : .white)
                
                
                
                BlackPianoKey(78).onTapGesture {    //F# 4  Eight Keys
                    midiHelper.toggleNote(78)
                }
                .offset(x: 528 + crack,y: 0)
                .foregroundColor(keyState[78] ? .teal : .black)
                
                WhiteGPianoKey(79).onTapGesture {   //G 4
                    midiHelper.toggleNote(79)
                }
                .offset(x: 565 + crack ,y: 0)
                .foregroundColor(keyState[79] ? .teal : .white)
                
                
                
                BlackPianoKey(80).onTapGesture {    //G# 4  Ten Keys
                    midiHelper.toggleNote(80)
                }
                .offset(x: 635 + crack,y: 0)
                .foregroundColor(keyState[80] ? .teal : .black)
                
                WhiteAPianoKey(81).onTapGesture {   //A 4
                    midiHelper.toggleNote(81)
                }
                .offset(x: 660 + crack,y: 0)
                .foregroundColor(keyState[81] ? .teal : .white)
                
                
                
            }
            .offset(x: 2655 + crack,y: 0)
            
           Group{
                //Group ???
                
                
                
                BlackPianoKey(82).onTapGesture {    //A# 4
                    midiHelper.toggleNote(82)
                }
                .foregroundColor(keyState[82] ? .teal : .black)
                .offset(x: 73.0 + crack, y: 0)
                
                WhiteBEPianoKey(83).onTapGesture {  //B 4
                    midiHelper.toggleNote(83)
                }
                .offset(x: 90 + crack, y: 0)
                .foregroundColor(keyState[83] ? .teal : .white)
               
               
               
               WhiteCFPianoKey(84).onTapGesture {  //C 5  Two Keys
                   midiHelper.toggleNote(84)
               }
               .offset(x: 185 + crack,y: 0)
               .foregroundColor(keyState[84] ? .teal : .white)
               
               BlackPianoKey(85).onTapGesture {    //C# 5
                   midiHelper.toggleNote(85)
               }
               .offset(x: 243 + crack,y: 0)
               .foregroundColor(keyState[85] ? .teal : .black)
               
               
               
               WhiteDPianoKey(86).onTapGesture {   //D 5 Four Keys
                   midiHelper.toggleNote(86)
               }
               .offset(x: 280 + crack,y: 0)
               .foregroundColor(keyState[86] ? .teal : .white)
               
               BlackPianoKey(87).onTapGesture {    //D# 5
                   midiHelper.toggleNote(87)
               }
               .offset(x: 357  + crack,y: 0)
               .foregroundColor(keyState[87] ? .teal : .black)
               
               
               
               WhiteBEPianoKey(88).onTapGesture {  //E 5  Six Keys
                   midiHelper.toggleNote(88)
               }
               .offset(x: 375 + crack,y: 0)
               .foregroundColor(keyState[88] ? .teal : .white)
               
               WhiteCFPianoKey(89).onTapGesture {  //F 5
                   midiHelper.toggleNote(89)
               }
               .offset(x: 470 + crack,y: 0)
               .foregroundColor(keyState[89] ? .teal : .white)
               
               
               
               BlackPianoKey(90).onTapGesture {    //F# 5  Eight Keys
                   midiHelper.toggleNote(90)
               }
               .offset(x: 528 + crack,y: 0)
               .foregroundColor(keyState[90] ? .teal : .black)
               
               WhiteGPianoKey(91).onTapGesture {   //G 5
                   midiHelper.toggleNote(91)
               }
               .offset(x: 565 + crack ,y: 0)
               .foregroundColor(keyState[91] ? .teal : .white)
                
            }
            .offset(x: 3320 + crack,y: 0)
            
            
            Group{
                
                BlackPianoKey(92).onTapGesture {    //G# 5  Two Keys
                    midiHelper.toggleNote(92)
                }
                .offset(x: -30.0 + crack,y: 0)
                .foregroundColor(keyState[92] ? .teal : .black)
                
                WhiteAPianoKey(93).onTapGesture {   //A 5
                    midiHelper.toggleNote(93)
                }
                .offset(x: -5.0 + crack,y: 0)
                .foregroundColor(keyState[93] ? .teal : .white)
                
                
                
                BlackPianoKey(94).onTapGesture {    //A# 5  Four Keys
                    midiHelper.toggleNote(94)
                }
                .foregroundColor(keyState[94] ? .teal : .black)
                .offset(x: 73.0 + crack, y: 0)
                
                WhiteBEPianoKey(95).onTapGesture {  //B 5
                    midiHelper.toggleNote(95)
                }
                .offset(x: 90 + crack, y: 0)
                .foregroundColor(keyState[95] ? .teal : .white)
               
               
               
               WhiteCFPianoKey(96).onTapGesture {  //C 6  Six Keys
                   midiHelper.toggleNote(96)
               }
               .offset(x: 185 + crack,y: 0)
               .foregroundColor(keyState[96] ? .teal : .white)
               
               BlackPianoKey(97).onTapGesture {    //C# 6
                   midiHelper.toggleNote(97)
               }
               .offset(x: 243 + crack,y: 0)
               .foregroundColor(keyState[97] ? .teal : .black)
               
               
               
               WhiteDPianoKey(98).onTapGesture {   //D 6 Eight Keys
                   midiHelper.toggleNote(98)
               }
               .offset(x: 280 + crack,y: 0)
               .foregroundColor(keyState[98] ? .teal : .white)
               
               BlackPianoKey(99).onTapGesture {    //D# 6
                   midiHelper.toggleNote(99)
               }
               .offset(x: 357  + crack,y: 0)
               .foregroundColor(keyState[99] ? .teal : .black)
               
               
               
               WhiteBEPianoKey(100).onTapGesture {  //E 6  Ten Keys
                   midiHelper.toggleNote(100)
               }
               .offset(x: 375 + crack,y: 0)
               .foregroundColor(keyState[100] ? .teal : .white)
               
               WhiteCFPianoKey(101).onTapGesture {  //F 6
                   midiHelper.toggleNote(101)
               }
               .offset(x: 470 + crack,y: 0)
               .foregroundColor(keyState[101] ? .teal : .white)
            }
            .offset(x: 3990,y: 0)
            
            Group{
                BlackPianoKey(102).onTapGesture {    //F# 6  Two Keys
                    midiHelper.toggleNote(102)
                }
                .offset(x: 528 + crack,y: 0)
                .foregroundColor(keyState[102] ? .teal : .black)
                
                WhiteGPianoKey(103).onTapGesture {   //G 6
                    midiHelper.toggleNote(103)
                }
                .offset(x: 565 + crack ,y: 0)
                .foregroundColor(keyState[103] ? .teal : .white)
                
                
                
                BlackPianoKey(104).onTapGesture {    //G# 6  Four Keys
                    midiHelper.toggleNote(104)
                }
                .offset(x: 635 + crack,y: 0)
                .foregroundColor(keyState[104] ? .teal : .black)
                
                WhiteAPianoKey(105).onTapGesture {   //A 6
                    midiHelper.toggleNote(105)
                }
                .offset(x: 660 + crack,y: 0)
                .foregroundColor(keyState[105] ? .teal : .white)
                
                
                
                BlackPianoKey(106).onTapGesture {    //A# 6  Six Keys
                    midiHelper.toggleNote(106)
                }
                .foregroundColor(keyState[106] ? .teal : .black)
                .offset(x: 737.0 + crack, y: 0)
                
                WhiteBEPianoKey(107).onTapGesture {  //B 6
                    midiHelper.toggleNote(107)
                    
                }
                .offset(x: 755 + crack, y: 0)
                .foregroundColor(keyState[107] ? .teal : .white)
                
                
                LastWhitePianoKey(108).onTapGesture {  //C 7
                    midiHelper.toggleNote(108)
                }
                .offset(x: 850 + crack,y: 0)
                .foregroundColor(keyState[108] ? .teal : .white)
            }
            .offset(x: 3990 ,y: 0)
        }
        .coordinateSpace(name: "myCoordinateSpace")
        .frame(width: 4940, height: 400, alignment: .topLeading)
        .background(Color.black)
        .cornerRadius(10)
        .padding(1)
        
        
        
    }
        
    


    struct FirstWhitePianoKey: Shape{
        let id = UUID()
        var note: UInt8
        
        init(_ note: UInt8){
            self.note = note
        
        }
        
        func path(in rect: CGRect) -> Path {
            var path = Path()
            
            path.move(to: CGPoint(x: 5,y: 0))
            path.addLine(to: CGPoint(x: 75,y: 0))
            path.addLine(to: CGPoint(x: 75,y: 250))
            path.addLine(to: CGPoint(x: 90,y: 250))
            path.addLine(to: CGPoint(x:90,y: 400))
            path.addLine(to: CGPoint(x: 5,y: 400))
            path.addLine(to: CGPoint(x: 5,y: 0))
            path.closeSubpath()
            return path
        }
        
       
        
    }

    struct LastWhitePianoKey: Shape{
        let id = UUID()
        var note: UInt8
        
        init(_ note: UInt8){
            self.note = note
        }
        func path(in rect: CGRect) -> Path {
            var path = Path()
            
            path.move(to: CGPoint(x: 0,y: 0))
            path.addLine(to: CGPoint(x: 90,y: 0))
            path.addLine(to: CGPoint(x:90,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 0))
            path.closeSubpath()
            return path
        }
        
    }

    struct WhiteCFPianoKey: Shape{
        let id = UUID()
        var note: UInt8
        
        init(_ note: UInt8){
            self.note = note
        }
        func path(in rect: CGRect) -> Path {
            var path = Path()
            
            path.move(to: CGPoint(x: 0,y: 0))
            path.addLine(to: CGPoint(x: 55,y: 0))
            path.addLine(to: CGPoint(x: 55,y: 250))
            path.addLine(to: CGPoint(x: 90,y: 250))
            path.addLine(to: CGPoint(x:90,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 0))
            path.closeSubpath()
            return path
        }
        
    }



    struct WhiteBEPianoKey: Shape{
        let id = UUID()
        var note: UInt8
        
        init(_ note: UInt8){
            self.note = note
            
        }
        
        func path(in rect: CGRect) -> Path {
            var path = Path()
            
            path.move(to: CGPoint(x: 36,y: 0))
            path.addLine(to: CGPoint(x: 90,y: 0))
            path.addLine(to: CGPoint(x: 90,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 250))
            path.addLine(to: CGPoint(x: 36,y: 250))
            path.addLine(to: CGPoint(x: 36,y: 0))
            path.closeSubpath()
            
            return path
        }
        
    }

    struct WhiteDPianoKey: Shape{
        let id = UUID()
        var note: UInt8
        
        init(_ note: UInt8){
            self.note = note
        }
        func path(in rect: CGRect) -> Path {
            var path = Path()
            
            path.move(to: CGPoint(x: 17,y: 0))
            path.addLine(to: CGPoint(x: 73,y: 0))
            path.addLine(to: CGPoint(x: 73,y: 250))
            path.addLine(to: CGPoint(x: 90,y: 250))
            path.addLine(to: CGPoint(x: 90,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 250))
            path.addLine(to: CGPoint(x: 17,y: 250))
            path.addLine(to: CGPoint(x: 17, y: 0))
            path.closeSubpath()
            return path
        }
        
    }

    struct WhiteAPianoKey: Shape{
        let id = UUID()
        var note: UInt8
        
        init(_ note: UInt8){
            self.note = note
        }
        func path(in rect: CGRect) -> Path {
            var path = Path()
            
            path.move(to: CGPoint(x: 28,y: 0))
            path.addLine(to: CGPoint(x: 74,y: 0))
            path.addLine(to: CGPoint(x: 74,y: 250))
            path.addLine(to: CGPoint(x: 90,y: 250))
            path.addLine(to: CGPoint(x: 90,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 250))
            path.addLine(to: CGPoint(x: 28,y: 250))
            path.addLine(to: CGPoint(x: 28, y: 0))
            path.closeSubpath()
            return path
        }
        
    }

    struct WhiteGPianoKey: Shape{
        let id = UUID()
        var note: UInt8
        
        init(_ note: UInt8){
            self.note = note
        }
        func path(in rect: CGRect) -> Path {
            var path = Path()
            
            path.move(to: CGPoint(x: 16,y: 0))
            path.addLine(to: CGPoint(x: 67,y: 0))
            path.addLine(to: CGPoint(x: 67,y: 250))
            path.addLine(to: CGPoint(x: 90,y: 250))
            path.addLine(to: CGPoint(x: 90,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 400))
            path.addLine(to: CGPoint(x: 0,y: 250))
            path.addLine(to: CGPoint(x: 16,y: 250))
            path.addLine(to: CGPoint(x: 16, y: 0))
            path.closeSubpath()
            return path
        }
        
    }

    struct BlackPianoKey: Shape {
        let id = UUID()
        var note: UInt8
        
        init(_ note: UInt8){
            self.note = note
        }
        func path(in rect: CGRect) -> Path {
            
            
            
            var path = Path()
            
            path.move(to: CGPoint(x: 0,y: 0))
            path.addLine(to: CGPoint(x: 50,y: 0))
            path.addLine(to: CGPoint(x: 50,y: 247))
            path.addLine(to: CGPoint(x: 0,y: 247))
            path.addLine(to: CGPoint(x: 0,y: 0))
            path.closeSubpath()
            return path
        }
        
        
    }

}
