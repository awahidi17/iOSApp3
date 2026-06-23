//  ArtworkDetailView.swift — Full artwork detail with hero image and heart button
import SwiftUI

struct ArtworkDetailView: View {
    let artwork: Artwork
    @EnvironmentObject var favoritesVM: FavoritesViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                heroImage
                infoCard.padding()
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Artwork Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) { heartButton }
        }
    }

    // MARK: Hero image with gradient fade into background
    private var heroImage: some View {
        ZStack(alignment: .bottom) {
            AsyncImage(url: artwork.imageURL) { phase in
                switch phase {
                case .success(let img):
                    img.resizable().scaledToFill()
                        .frame(maxWidth: .infinity).frame(height: 320).clipped()
                case .failure:
                    imagePlaceholder
                case .empty:
                    ZStack {
                        Color(red: 0.15, green: 0.08, blue: 0.35)
                        ProgressView().tint(.orange).scaleEffect(1.4)
                    }.frame(maxWidth: .infinity).frame(height: 320)
                @unknown default:
                    imagePlaceholder
                }
            }
            // Gradient blends the image into the card below
            LinearGradient(
                colors: [.clear,
                         Color(.systemGroupedBackground).opacity(0.7),
                         Color(.systemGroupedBackground)],
                startPoint: .center, endPoint: .bottom
            ).frame(height: 180)
        }
    }

    private var imagePlaceholder: some View {
        ZStack {
            Color(red: 0.15, green: 0.08, blue: 0.35)
            VStack(spacing: 8) {
                Image(systemName: "photo.fill")
                    .font(.system(size: 44)).foregroundColor(.white.opacity(0.3))
                Text("Image unavailable").foregroundColor(.white.opacity(0.4)).font(.caption)
            }
        }.frame(maxWidth: .infinity).frame(height: 320)
    }

    // MARK: Metadata card
    private var infoCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(artwork.title).font(.title2).fontWeight(.bold).padding(.bottom, 4)

            if let dept = artwork.departmentTitle {
                Text(dept.uppercased())
                    .font(.caption2).fontWeight(.heavy).tracking(1.2)
                    .foregroundColor(.orange).padding(.bottom, 16)
            }

            Divider().padding(.bottom, 12)

            Group {
                DetailRowView(icon: "person.fill",         color: .purple, title: "Artist / Origin",
                              value: artwork.artistDisplay  ?? "Not available")
                Divider().padding(.leading, 50)
                DetailRowView(icon: "calendar",            color: .blue,   title: "Date",
                              value: artwork.dateDisplay    ?? "Not available")
                Divider().padding(.leading, 50)
                DetailRowView(icon: "paintbrush.fill",     color: .orange, title: "Medium",
                              value: artwork.mediumDisplay  ?? "Not available")
                Divider().padding(.leading, 50)
                DetailRowView(icon: "building.columns.fill", color: .teal, title: "Department",
                              value: artwork.departmentTitle ?? "Not available")
                Divider().padding(.leading, 50)
                DetailRowView(icon: "number",              color: .pink,   title: "Artwork ID",
                              value: "\(artwork.id)")
            }

            Text("Data provided by the Art Institute of Chicago API")
                .font(.caption2).foregroundColor(.secondary)
                .multilineTextAlignment(.center).frame(maxWidth: .infinity).padding(.top, 20)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: -2)
    }

    // MARK: Heart toggle button
    private var heartButton: some View {
        let fav = favoritesVM.isFavorite(artwork)
        return Button { favoritesVM.toggle(artwork) } label: {
            Image(systemName: fav ? "heart.fill" : "heart")
                .font(.title3)
                .foregroundColor(fav ? .red : .primary)
                .scaleEffect(fav ? 1.15 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.5), value: fav)
        }
    }
}
