//  ArtworkCardView.swift — Purple gradient card used in search and favourites lists
import SwiftUI

struct ArtworkCardView: View {
    let artwork: Artwork

    var body: some View {
        HStack(spacing: 14) {
            // Thumbnail downloaded asynchronously from AIC IIIF server
            AsyncImage(url: artwork.imageURL) { phase in
                switch phase {
                case .success(let img):
                    img.resizable().scaledToFill()
                case .failure:
                    Image(systemName: "paintpalette.fill")
                        .font(.title2).foregroundColor(.purple.opacity(0.5))
                case .empty:
                    Color.purple.opacity(0.08).overlay(ProgressView())
                @unknown default:
                    Color.purple.opacity(0.08)
                }
            }
            .frame(width: 70, height: 70)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(RoundedRectangle(cornerRadius: 10)
                .strokeBorder(Color.purple.opacity(0.2), lineWidth: 1))

            // Title, artist, and optional date badge
            VStack(alignment: .leading, spacing: 4) {
                Text(artwork.title)
                    .font(.headline).foregroundColor(.white).lineLimit(1)
                Text(artwork.artistDisplay ?? "Unknown Artist")
                    .font(.subheadline).foregroundColor(.white.opacity(0.75)).lineLimit(1)
                if let date = artwork.dateDisplay {
                    Text(date)
                        .font(.caption).fontWeight(.medium)
                        .padding(.horizontal, 8).padding(.vertical, 2)
                        .background(Color.orange.opacity(0.85))
                        .foregroundColor(.white)
                        .clipShape(Capsule())
                }
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption).foregroundColor(.white.opacity(0.4))
        }
        .padding(14)
        .background(LinearGradient(
            colors: [Color(red: 0.30, green: 0.15, blue: 0.55),
                     Color(red: 0.20, green: 0.10, blue: 0.45)],
            startPoint: .topLeading, endPoint: .bottomTrailing))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.18), radius: 6, x: 0, y: 3)
    }
}
