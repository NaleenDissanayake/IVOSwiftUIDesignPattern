//
//  ContentView+Observed.swift
//  IVOSwiftUIDesignPattern
//
//  Created by Naleen Dissanayake on 2026/01/29.
//

import SwiftUI
import Combine

extension ContentView {
    
    class Observed: ObservableObject {
        @Published var profile = Profile()
        
        func fetchProfile(completion: @escaping (Error?) -> ()) {
            let profile = Profile(name: "Naleen")
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.profile = profile
                completion(nil)
            }
        }
    }
}
