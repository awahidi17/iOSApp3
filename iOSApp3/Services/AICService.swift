//  AICService.swift — Art Institute of Chicago public API (no key required)
//  Docs: https://api.artic.edu/docs/
import Foundation

final class AICService {
    static let shared = AICService()
    private init() {}
    private let base = "https://api.artic.edu/api/v1"

    // Searches the collection, then fetches full details for each result
    func searchArtworks(query: String) async throws -> [Artwork] {
        var comps = URLComponents(string: "\(base)/artworks/search")
        comps?.queryItems = [
            URLQueryItem(name: "q",      value: query),
            URLQueryItem(name: "limit",  value: "12"),
            URLQueryItem(name: "fields", value: "id,title"),
        ]
        guard let url = comps?.url else { throw URLError(.badURL) }

        // First request: lightweight search returning IDs only
        let (data, _) = try await URLSession.shared.data(from: url)
        let response  = try JSONDecoder().decode(SearchResponse.self, from: data)

        // Second pass: fetch full detail for each result
        var results: [Artwork] = []
        for item in response.data {
            if let detail = try? await fetchDetail(id: item.id), detail.imageId != nil {
                results.append(detail)
            }
        }
        return results
    }

    // Fetches full artwork record including image ID, artist, date, medium, department
    private func fetchDetail(id: Int) async throws -> Artwork {
        let fields = "id,title,artist_display,date_display,medium_display,department_title,image_id"
        guard let url = URL(string: "\(base)/artworks/\(id)?fields=\(fields)") else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(ArtworkDetailResponse.self, from: data).data
    }
}
