//  ContentView.swift — Root TabView with Search and Favourites tabs
import SwiftUI

struct ContentView: View {
    @EnvironmentObject var favoritesVM: FavoritesViewModel

    var body: some View {
        TabView {
            SearchView()
                .tabItem { Label("Search", systemImage: "magnifyingglass") }

            FavoritesView()
                .tabItem { Label("Favourites", systemImage: "heart.fill") }
                .badge(favoritesVM.favorites.count > 0 ? favoritesVM.favorites.count : 0)
        }
        .preferredColorScheme(.dark)
        .tint(.orange)
    }
}
