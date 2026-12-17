//
//  ContentView.swift
//  HappyMoments
//
//  Created by Ajay Athmakuri  on 01/05/26.
//  Copyright © 2026 Ajay Athmakuri. All rights reserved.
    

import SwiftUI

@available(iOS 18.0, *)
struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Moments", systemImage: "moon.stars.fill") {
                MomentsView()
            }
            Tab("Achievements", systemImage: "medal.fill") {
              Text("Under Development")
            }
        }
    }
}

#Preview {
    if #available(iOS 17.0, *) {
        if #available(iOS 18.0, *) {
            ContentView()
                .sampleDataContainer()
        } else {
            // Fallback on earlier versions
        }
    } else {
        // Fallback on earlier versions
    }
        
}
