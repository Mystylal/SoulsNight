//
//  InfoView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct InfoView: View {
    var titleOn: Bool
    var rowHeight: Double
    let posts: [Post]
    var body: some View {
        NavigationView {
            List(posts) { post in
                NavigationLink {
                    InfoDetails(post: post)
                } label: {
                    InfoRow(post: post, rowHeight: rowHeight)
                        .padding(.horizontal, 8)
                        
                }
            }
            .navigationTitle(titleOn ? "Souls Night" : "")
        }
    }
}

#Preview {
    InfoView(titleOn: true, rowHeight: 84, posts: postData)
}
