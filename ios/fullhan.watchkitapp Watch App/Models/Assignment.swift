
import Foundation

struct Assignment: Codable, Identifiable {
    let date: Date
    let summary: String
    let id: String
    let description: String?
    
    enum CodingKeys: String, CodingKey {
        case date
        case summary
        case id = "uid"
        case description
      }
}

struct Assignments: Codable {
    let lastUpdated: Date
    let items: [Assignment]
}
