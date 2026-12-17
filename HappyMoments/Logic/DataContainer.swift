//
//  DataContainer.swift
//  HappyMoments
//
//  Created by Ajay Athmakuri  on 01/05/26.
//  Copyright © 2026 Ajay Athmakuri. All rights reserved.

import SwiftUI
import SwiftData

@available(iOS 17, *)
@Observable
@MainActor
class DataContainer {
    let modelContainer: ModelContainer
    var badgeManager: BadgeManager

    var context: ModelContext {
        modelContainer.mainContext
    }
    
    init(includeSampleMoments: Bool = false) {
        let schema = Schema([
            MomentM.self,
            Badge.self
        ])
        
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: includeSampleMoments
        )
        
        do {
            modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
            badgeManager = BadgeManager(modelContainer: modelContainer)
            
            try badgeManager.loadBadgesIfNeeded()
            
            if includeSampleMoments {
                loadSampleMoments()
            }
            
            try context.save()
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }
    
    private func loadSampleMoments() {
        for moment in MomentM.sampleData {
            context.insert(moment)
        }
    }
    
}

@available(iOS 17, *)
private let sampleContainer = DataContainer(includeSampleMoments: true)

extension View {
    @available(iOS 17.0, *)
    func sampleDataContainer() -> some View {
        self
            .environment(sampleContainer)
            .modelContainer(sampleContainer.modelContainer)
    }
}
