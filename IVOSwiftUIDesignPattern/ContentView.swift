//
//  ContentView.swift
//  IVOSwiftUIDesignPattern
//
//  Created by Naleen Dissanayake on 2026/01/29.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var observed = Observed()
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, \(observed.profile.name)")
        }
        .padding()
        .onAppear {
            fetchProfile()
        }
    }
    
    private func fetchProfile() {
        observed.fetchProfile { err in
            if let err {
                print("Error fetching profile: \(err.localizedDescription)")
                return
            }
        }
    }
}

#Preview {
    ContentView()
}
