//
//  BadgeManager.swift
//  HappyMoments
//
//  Created by Ajay Athmakuri  on 18/05/26.
//  Copyright © 2026 Ajay Athmakuri. All rights reserved.
    

import Foundation
import SwiftData

@available(iOS 17, *)
class BadgeManager {
    private let modelContainer: ModelContainer
    
    init(modelContainer: ModelContainer) {
        self.modelContainer = modelContainer
    }
    
    func unlockBadges(newMoment: MomentM) throws {
        let context = modelContainer.mainContext
        let moments = try context.fetch(FetchDescriptor<MomentM>())
        
        
    }
    
    func loadBadgesIfNeeded() throws {
        let context = modelContainer.mainContext
        var fetchDiscriptor = FetchDescriptor<Badge>()
        fetchDiscriptor.fetchLimit = 1
        let existingBadges = try context.fetch(fetchDiscriptor)
        if existingBadges.isEmpty {
            for details in BadgeDetails.allCases {
                context.insert(Badge(details: details))
            }
        }
        
    }
}
