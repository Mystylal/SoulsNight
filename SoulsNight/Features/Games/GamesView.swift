//
//  InfoView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct GamesView: View {
    var titleOn: Bool
    var rowHeight: Double
    let posts: [Game]
    var body: some View {
        NavigationView {
            List(posts) { post in
                NavigationLink {
                    GameDetailsView(post: post)
                } label: {
                    GameRow(post: post, rowHeight: rowHeight)
                        .padding(.horizontal, 8)
                        
                }
            }
            .navigationTitle(titleOn ? "Souls Night" : "")
        }
    }
}

#Preview {
    GamesView(titleOn: true, rowHeight: 84, posts: postData)
}
