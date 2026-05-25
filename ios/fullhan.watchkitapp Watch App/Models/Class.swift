
import Foundation

struct Class: Codable, Identifiable {
    let startDate: Date
    let endDate: Date
    let summary: String
    let id: String
    let classPeriod: Int
    let classStatus: String
    let location: String?
    
    enum CodingKeys: String, CodingKey {
        case startDate
        case endDate
        case summary
        case id = "uid"
        case classPeriod
        case classStatus
        case location
      }
}

struct Classes: Codable {
    let lastUpdated: Date
    let items: [Class]
}
