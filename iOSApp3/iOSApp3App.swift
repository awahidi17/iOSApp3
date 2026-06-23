//  iOSApp3App.swift — Author: Ahmad Wahidi
import SwiftUI

@main
struct iOSApp3App: App {
    @StateObject private var favoritesViewModel = FavoritesViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(favoritesViewModel)
        }
    }
}
