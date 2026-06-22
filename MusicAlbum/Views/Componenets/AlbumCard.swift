//
//  Album.swift
//  MusicAlbum
//
//  Created by Jonathan Heinzman on 6/22/26.
//
import SwiftUI

struct AlbumCard: View {
    
    let album: Album
    
    var body: some View {
        
        ZStack {
            RoundedRectangle(cornerRadius: 16)
                .fill(album.color.opacity(0.15))
            
            VStack(spacing: 8) {
                
                RoundedRectangle(cornerRadius: 12)
                    .fill(album.color)
                    .frame(height: 120)
                
                Text(album.title)
                    .font(.headline)
                    .bold()
                
                Text(album.artist)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .frame(maxWidth: .infinity)
        .frame(height: 210)
    }
}

#Preview {
    AlbumCard(album: albums[0])
}
