//  Artwork.swift — Data models for the Art Institute of Chicago API
import Foundation

struct Artwork: Identifiable, Codable, Equatable {
    let id: Int
    let title: String
    let artistDisplay: String?
    let dateDisplay: String?
    let mediumDisplay: String?
    let departmentTitle: String?
    let imageId: String?

    enum CodingKeys: String, CodingKey {
        case id, title
        case artistDisplay   = "artist_display"
        case dateDisplay     = "date_display"
        case mediumDisplay   = "medium_display"
        case departmentTitle = "department_title"
        case imageId         = "image_id"
    }

    // Builds the IIIF image URL from the artwork's image identifier
    var imageURL: URL? {
        guard let imageId = imageId else { return nil }
        return URL(string: "https://www.artic.edu/iiif/2/\(imageId)/full/843,/0/default.jpg")
    }
}

// Top-level wrappers for API JSON decoding
struct SearchResponse: Codable { let data: [Artwork] }
struct ArtworkDetailResponse: Codable { let data: Artwork }
