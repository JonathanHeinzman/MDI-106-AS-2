//
//  AlbumModel.swift
//  MusicAlbum
//
//  Created by Jonathan Heinzman on 6/22/26.
//

import Foundation
import SwiftUI

struct Album: Identifiable {
    let id: UUID = UUID()
    let title: String
    let artist: String
    let color: Color
}

