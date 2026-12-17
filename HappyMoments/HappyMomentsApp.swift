//
//  HappyMomentsApp.swift
//  HappyMoments
//
//  Created by Ajay Athmakuri  on 01/05/26.
//  Copyright © 2026 Ajay Athmakuri. All rights reserved.
    

import SwiftUI
import SwiftData

@available(iOS 17, *)
@main
struct HappyMomentsApp: App {
    
    let dataContainer = DataContainer()
    
    var body: some Scene {
        WindowGroup {
            if #available(iOS 18.0, *) {
                ContentView()
                    .environment(dataContainer)
            } else {
                // Fallback on earlier versions
            }
        }
        .modelContainer(dataContainer.modelContainer)
    }
}
