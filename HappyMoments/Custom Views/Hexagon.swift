//
//  Hexagon.swift
//  HappyMoments
//
//  Created by Ajay Athmakuri  on 04/05/26.
//  Copyright © 2026 Ajay Athmakuri. All rights reserved.
    

import SwiftUI
import CoreMedia

@available(iOS 17, *)
struct Hexagon<Content: View>: View {
    private let borderWidth: CGFloat = 2.0
    var borderColor: Color = .ember
    var layout: HexagonLayout = .standard
    var moment: MomentM? = nil
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        ZStack {
            if let background = moment?.image {
                Image(uiImage: background)
                    .resizable()
                    .scaledToFill()
                
            }
            content()
                .frame(width: layout.size, height: layout.size)
        }
        .mask {
            Image(systemName: "hexagon.fill")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: layout.size - borderWidth, height: layout.size - borderWidth)
        }
        .background {
            Image(systemName: "hexagon.fill")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: layout.size, height: layout.size)
                .foregroundStyle(borderColor)
        }
        .frame(width: layout.size, height: layout.size)
       
    }
}

#Preview {
    if #available(iOS 17.0, *) {
        Hexagon(moment: MomentM.imageSample) {
            Text(MomentM.imageSample.title)
                .foregroundStyle(Color.white)
        }
        .sampleDataContainer()
    } else {
        // Fallback on earlier versions
    }
}
