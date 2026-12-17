//
//  MomentHexagonView.swift
//  HappyMoments
//
//  Created by Ajay Athmakuri  on 04/05/26.
//  Copyright © 2026 Ajay Athmakuri. All rights reserved.
    

import SwiftUI

@available(iOS 17, *)
struct MomentHexagonView: View {
    var moment: MomentM
    @State var layout: HexagonLayout = .standard
    
    var body: some View {
        Hexagon(layout: layout, moment: moment) {
            hexagonContent()
        }
    }
    
    private func hexagonContent() -> some View {
        ZStack(alignment: .bottom) {
            if showImage {
                Color.clear
                contentStack()
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)
                    .background(.ultraThinMaterial)
            } else {
                Color.ember
                contentStack()
                    .frame(height: layout.size * 0.80)
            }
            Text(moment.timestamp.formatted(
                .dateTime
                    .month(.abbreviated).day()
            ))
            .font(.footnote)
            .padding(.bottom, layout.size * 0.08)
            .frame(maxWidth: layout.size / 3)
            .frame(maxHeight: layout.timestampHeight)
        }
        .foregroundStyle(.white)
    }
    
    private func contentStack() -> some View {
        VStack(alignment: .leading) {
            Text(moment.title)
                .font(layout.titleFont)
            if !moment.note.isEmpty, !showImage {
                Text(moment.note)
                    .font(layout.bodyFont)
                
            }
        }
        .frame(maxWidth: layout.size * 0.80)
        .frame(maxHeight: layout.size * (showImage ? 0.15 : 0.50))
        .padding(.bottom, layout.size * layout.textBottomPadding)
        .fixedSize(horizontal: false, vertical: true)
    }
    
    private var showImage: Bool {
        moment.image != nil
    }
}

#Preview {
    ScrollView {
        if #available(iOS 17, *) {
            MomentHexagonView(moment: MomentM.imageSample)
            MomentHexagonView(moment: MomentM.imageSample, layout: .large)
            MomentHexagonView(moment: MomentM.sample)
            MomentHexagonView(moment: MomentM.sample, layout: .large)
        } else {
            // Fallback on earlier versions
        }
    }
}
