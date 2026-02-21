//
//  SettingsView.swift
//  Scorpio's Flamethrower
//
//  Created by Ian McHale on 2/21/26.
//


import SwiftUI

struct SettingsView: View {
    @StateObject var manager = FlamethrowerManager.shared
    
    var body: some View {
        Form {
            Section(header: Text("Safety Measures"), footer: Text("Automatically stops the test if battery drops below 20% to prevent unexpected shutdowns.")) {
                Toggle("Battery Protection", isOn: $manager.batteryProtectionEnabled)
                    .tint(.orange)
            }
        }
        .navigationTitle("Advanced Settings")
    }
}
