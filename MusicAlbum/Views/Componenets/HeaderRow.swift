//
//  HeaderRow.swift
//  MusicAlbum
//
//  Created by Jonathan Heinzman on 6/22/26.
//

import SwiftUI

struct HeaderRow: View {
    
    var body: some View {
        
        HStack {
            Text("My Albums")
                .font(.title2)
                .bold()
            
            Spacer()
            
            Text("\(albums.count) albums")
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal)
    }
}

#Preview {
    HeaderRow()
}
