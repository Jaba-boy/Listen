//
//  PickView.swift
//  Listen
//
//  Created by Stephen Rowe on 1/4/25.
//

import SwiftUI
import CoreMIDI

struct PickView: View {
    @State private var selectedDevice: String = ""
    @State private var devices: [String] = []
        
        var body: some View {
            VStack {
                Text("Selected: \(selectedDevice)")
                Picker("Select Device", selection: $selectedDevice)  {
                    ForEach(devices, id: \.self) { device in
                        Text("\(device)")
                    }
                }
            }
            .padding()
            .fixedSize()
            .task {
                self.devices = getMIDIDeviceList()
            }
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
}

struct PickView_Previews: PreviewProvider {
    static var previews: some View {
        PickView()
    }
}
