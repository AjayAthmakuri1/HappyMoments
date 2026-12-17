//
//  BadgeDetailView.swift
//  HappyMoments
//
//  Created by Ajay Athmakuri  on 18/05/26.
//  Copyright © 2026 Ajay Athmakuri. All rights reserved.
    

import SwiftUI

@available(iOS 17, *)
struct BadgeDetailView: View {
    var badge: Badge
    
    var body: some View {
        VStack(spacing: 8) {
            Image(badge.details.image)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 140, height: 140)
            Text(badge.details.title)
                .font(.title.bold())
            Text(badge.details.congratulatoryMessage)
                .font(.body)
            Spacer()
            
        }
        .padding()
        .frame(width: 320, height: 410)
        .multilineTextAlignment(.center)
        .foregroundStyle(.white)
        .background(badge.details.color.opacity(0.8))
        .clipShape(RoundedRectangle(cornerRadius: 16.0))
    }
}

#Preview {
    if #available(iOS 17, *) {
        BadgeDetailView(badge: .sample)
    } else {
        // Fallback on earlier versions
    }
}
