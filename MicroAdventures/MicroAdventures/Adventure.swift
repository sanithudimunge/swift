import Foundation
import MapKit

public enum AdventureCategory: String, CaseIterable, Identifiable, Codable {
    case hike = "Hike"
    case bike = "Bike"
    case run = "Run"
    case paddle = "Paddle"
    case climb = "Climb"
    public var id: String { rawValue }
}

public enum EffortLevel: String, CaseIterable, Identifiable, Codable {
    case easy = "Easy"
    case moderate = "Moderate"
    case hard = "Hard"
    public var id: String { rawValue }
}

public struct Adventure: Identifiable, Hashable, Codable {
    public let id: UUID
    public var title: String
    public var description: String
    public var category: AdventureCategory
    public var effort: EffortLevel
    public var locationName: String
    public var latitude: Double
    public var longitude: Double
    public var isCompleted: Bool

    public init(id: UUID = UUID(), title: String, description: String, category: AdventureCategory, effort: EffortLevel, locationName: String, latitude: Double, longitude: Double, isCompleted: Bool = false) {
        self.id = id
        self.title = title
        self.description = description
        self.category = category
        self.effort = effort
        self.locationName = locationName
        self.latitude = latitude
        self.longitude = longitude
        self.isCompleted = isCompleted
    }
}

public enum SampleData {
    public static let adventures: [Adventure] = [
        Adventure(
            title: "Sunset Ridge Loop",
            description: "A quick 3-mile loop with a scenic overlook perfect for golden hour.",
            category: .hike,
            effort: .moderate,
            locationName: "Yosemite Valley",
            latitude: 37.7456,
            longitude: -119.5331,
            isCompleted: false
        ),
        Adventure(
            title: "River Bend Paddle",
            description: "Calm water paddle with wildlife spotting opportunities.",
            category: .paddle,
            effort: .easy,
            locationName: "American River",
            latitude: 38.5920,
            longitude: -121.3510
        ),
        Adventure(
            title: "Granite Face Toprope",
            description: "Short approach to a sunny crag with solid granite routes.",
            category: .climb,
            effort: .hard,
            locationName: "Lover's Leap",
            latitude: 38.8252,
            longitude: -120.1396
        ),
        Adventure(
            title: "Coastal Cruiser",
            description: "Scenic coastal bike with rolling hills and ocean views.",
            category: .bike,
            effort: .moderate,
            locationName: "Point Reyes",
            latitude: 38.0690,
            longitude: -122.8060
        ),
        Adventure(
            title: "Park Loop Run",
            description: "Fast 5K loop with a couple of short climbs.",
            category: .run,
            effort: .easy,
            locationName: "Golden Gate Park",
            latitude: 37.7694,
            longitude: -122.4862
        ),
        Adventure(
            title: "Alpine Lake Circuit",
            description: "High-elevation loop with wildflowers and lake views.",
            category: .hike,
            effort: .hard,
            locationName: "Desolation Wilderness",
            latitude: 38.9399,
            longitude: -120.1426
        )
    ]
}
