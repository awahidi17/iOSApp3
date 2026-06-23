//  SearchViewModel.swift — Bridges SearchView and AICService
import SwiftUI
import Combine

@MainActor
final class SearchViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var artworks: [Artwork] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil

    // Quick-search chips shown on the welcome screen
    let suggestions = ["Monet", "Picasso", "Rembrandt", "Warhol",
                       "Van Gogh", "Matisse", "Seurat", "Klimt"]

    func search() async {
        let q = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else {
            errorMessage = "Please enter an artist name or keyword."
            return
        }
        isLoading = true
        errorMessage = nil
        artworks = []
        do {
            artworks = try await AICService.shared.searchArtworks(query: q)
            if artworks.isEmpty {
                errorMessage = "No artworks found for \(q). Try another keyword."
            }
        } catch {
            errorMessage = "Could not load results. Check your connection and try again."
        }
        isLoading = false
    }

    // Called when user taps a suggestion chip
    func applySuggestion(_ s: String) async {
        searchText = s
        await search()
    }
}
