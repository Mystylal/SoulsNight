//
//  InfoRow.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct InfoRow: View {
    let post: Post
    let rowHeight: Double
    var body: some View {
        HStack (spacing:12) {
            post.image
                .resizable()
                .scaledToFill()
                .frame(width: 64, height: min(84, CGFloat(rowHeight) - 16))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            Text(post.title)
                .font(.headline)
                .lineLimit(2)
                .padding(.leading, 8)
                
        }
        .frame(minHeight: CGFloat(rowHeight))
    }
}

