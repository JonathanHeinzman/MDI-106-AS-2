//
//  ContentView.swift
//  MusicAlbum
//
//  Created by Jonathan Heinzman on 6/20/26.
//

import SwiftUI

var albums: [Album] = [
    Album(title: "Voicenotes", artist: "Charlie Puth", color: .yellow),
    Album(title: "- % + x =", artist: "Ed Sheeran", color: .red),
    Album(title: "State of the Heart", artist: "Patrick Droney", color: .blue),
    Album(title: "The Human Condition", artist: "Jon Bellion", color: .black),
    Album(title: "Water is Wild", artist: "Jonathan David Heinzman", color: .orange),
    Album(title: "Neon", artist: "John Mayer", color: .purple),
    Album(title: "Cardiac Arrest", artist: "Bad Suns", color: .pink),
    Album(title: "Victory", artist: "Bethel Music", color: .mint),
    Album(title: "Abbey Road", artist: "The Beatles", color: .green),
    Album(title: "Waves of Worship", artist: "Brent Anderson", color: .teal)
]

struct ContentView: View {
    
    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        
        ScrollView {
            
            VStack(alignment: .leading, spacing: 20) {
                
                HeaderRow()
                
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(albums) { album in
                        AlbumCard(album: album)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.top)
        }
    }
}

#Preview {
    ContentView()
}
