//  FavoritesView.swift — Saved artworks tab. Long-press a card to remove it.
import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var favoritesVM: FavoritesViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color(red: 0.08, green: 0.04, blue: 0.22),
                             Color(red: 0.12, green: 0.06, blue: 0.32)],
                    startPoint: .top, endPoint: .bottom
                ).ignoresSafeArea()

                if favoritesVM.favorites.isEmpty {
                    // Empty state
                    VStack(spacing: 16) {
                        Image(systemName: "heart.slash.fill")
                            .font(.system(size: 60)).foregroundColor(.white.opacity(0.2))
                        Text("No Favourites Yet")
                            .font(.title3).fontWeight(.semibold).foregroundColor(.white.opacity(0.6))
                        Text("Tap the heart on any artwork detail page to save it here.")
                            .font(.subheadline).multilineTextAlignment(.center)
                            .foregroundColor(.white.opacity(0.4)).padding(.horizontal, 40)
                    }
                } else {
                    // Saved artworks list
                    ScrollView {
                        VStack(spacing: 8) {
                            HStack {
                                Text("\(favoritesVM.favorites.count) saved artwork\(favoritesVM.favorites.count == 1 ? "" : "s")")
                                    .font(.caption).fontWeight(.semibold)
                                    .foregroundColor(.white.opacity(0.5))
                                    .textCase(.uppercase).tracking(0.8)
                                Spacer()
                            }.padding(.horizontal).padding(.top, 8)

                            ForEach(favoritesVM.favorites) { artwork in
                                NavigationLink(destination: ArtworkDetailView(artwork: artwork)) {
                                    ArtworkCardView(artwork: artwork).padding(.horizontal)
                                }
                                .buttonStyle(PlainButtonStyle())
                                // Long-press to remove from favourites
                                .contextMenu {
                                    Button(role: .destructive) {
                                        favoritesVM.toggle(artwork)
                                    } label: {
                                        Label("Remove from Favourites", systemImage: "heart.slash")
                                    }
                                }
                            }
                        }.padding(.bottom, 20)
                    }
                }
            }
            .navigationTitle("Favourites")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(Color(red: 0.08, green: 0.04, blue: 0.22), for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}
