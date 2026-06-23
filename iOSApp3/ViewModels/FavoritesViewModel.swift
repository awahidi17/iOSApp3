//  FavoritesViewModel.swift — Manages saved artworks, shared app-wide via @EnvironmentObject
import SwiftUI
import Combine

@MainActor
final class FavoritesViewModel: ObservableObject {
    @Published var favorites: [Artwork] = []

    func isFavorite(_ artwork: Artwork) -> Bool {
        favorites.contains(where: { $0.id == artwork.id })
    }

    // Adds or removes an artwork from the saved list
    func toggle(_ artwork: Artwork) {
        if isFavorite(artwork) {
            favorites.removeAll(where: { $0.id == artwork.id })
        } else {
            favorites.append(artwork)
        }
    }

    func remove(at offsets: IndexSet) {
        favorites.remove(atOffsets: offsets)
    }
}
