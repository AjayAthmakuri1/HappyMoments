//
//  Badge.swift
//  HappyMoments
//
//  Created by Ajay Athmakuri  on 18/05/26.
//  Copyright © 2026 Ajay Athmakuri. All rights reserved.
    

import Foundation
import SwiftData

@available(iOS 17, *)
@Model
class Badge {
    var details: BadgeDetails
    var moment: MomentM?
    var timestamp: Date?

    init(details: BadgeDetails) {
        self.details = details
        self.moment = nil
        self.timestamp = nil
    }
    
}

@available(iOS 17, *)
extension Badge {
    static var sample: Badge {
        let badge = Badge(details: .firstEntry)
        badge.timestamp = .now
        return badge
    }
    
}
