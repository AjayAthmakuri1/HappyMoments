//
//  MomentsView.swift
//  HappyMoments
//
//  Created by Ajay Athmakuri  on 01/05/26.
//  Copyright © 2026 Ajay Athmakuri. All rights reserved.
    

import SwiftUI
import SwiftData

@available(iOS 17.0, *)
struct MomentsView: View {
    @State private var showCreateMoment = false
    @Query(sort: \MomentM.timestamp)
    private var moments: [MomentM]
    static let offsetAmount: CGFloat = 70.0

    var body: some View {

        NavigationStack {
            if #available(iOS 18.0, *) {
                ScrollView {
                    pathItems
                        .frame(maxWidth: .infinity)
                }
                .overlay {
                    if moments.isEmpty {
                        ContentUnavailableView {
                            Label("No moments yet!", systemImage: "exclamationmark.circle.fill")
                        } description: {
                            Text("Post a note or photo to start filling this space with gratitude.")
                        }
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .primaryAction) {
                        Button {
                            showCreateMoment = true
                        } label: {
                            Image(systemName: "plus")
                        }
                        .sheet(isPresented: $showCreateMoment) {
                            MomentEntryView()
                        }
                    }
                }
                .defaultScrollAnchor(.bottom, for: .initialOffset)
                .defaultScrollAnchor(.bottom, for: .sizeChanges)
                .defaultScrollAnchor(.top, for: .alignment)
                .navigationTitle("Grateful Moments")
            } else {
                // Fallback on earlier versions
            }
        }
    }
    
    private var pathItems: some View {
        ForEach(moments.enumerated(), id: \.0) {index, moment in
            NavigationLink {
                MomentDetailView(moment: moment)
            } label: {
                if moment == moments.last {
                    MomentHexagonView(moment: moment, layout: .large)
                } else {
                    MomentHexagonView(moment: moment)
                        .offset(x: sin(Double(index) * .pi / 2) * Self.offsetAmount)
                }
                
            }
            .scrollTransition { content, phase in
                content
                    .opacity(phase.isIdentity ? 1 : 0)
                    .scaleEffect(phase.isIdentity ? 1 : 0.8)
            }
        }
    }
}

#Preview {
    if #available(iOS 17.0, *) {
        MomentsView()
            .sampleDataContainer()
    } else {
        // Fallback on earlier versions
    }
}
#Preview("No moments") {
    if #available(iOS 17.0, *) {
        MomentsView()
            .modelContainer(for: [MomentM.self])
            .environment(DataContainer())
    } else {
        // Fallback on earlier versions
    }
}
