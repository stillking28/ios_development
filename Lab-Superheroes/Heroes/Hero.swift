//
//  Hero.swift
//  Heroes
//
//  Codable models for https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/all.json
//  Real data is messy: "-", null, "0 cm" and empty strings appear, so every text field is optional
//  and is shown through `HeroText.display(_:)`.
//
//  The models are `nonisolated` so they can be decoded on URLSession's background queue.
//

import Foundation

nonisolated struct Hero: Decodable, Sendable {
    let id: Int
    let name: String
    let powerstats: Powerstats
    let appearance: Appearance
    let biography: Biography
    let work: Work
    let connections: Connections
    let images: HeroImages
}

nonisolated struct Powerstats: Decodable, Sendable {
    let intelligence: Int?
    let strength: Int?
    let speed: Int?
    let durability: Int?
    let power: Int?
    let combat: Int?
}

nonisolated struct Appearance: Decodable, Sendable {
    let gender: String?
    let race: String?
    let height: [String]?
    let weight: [String]?
    let eyeColor: String?
    let hairColor: String?
}

nonisolated struct Biography: Decodable, Sendable {
    let fullName: String?
    let alterEgos: String?
    let aliases: [String]?
    let placeOfBirth: String?
    let firstAppearance: String?
    let publisher: String?
    let alignment: String?
}

nonisolated struct Work: Decodable, Sendable {
    let occupation: String?
    let base: String?
}

nonisolated struct Connections: Decodable, Sendable {
    let groupAffiliation: String?
    let relatives: String?
}

nonisolated struct HeroImages: Decodable, Sendable {
    let xs: String?
    let sm: String?
    let md: String?
    let lg: String?
}

// MARK: - Cleaning messy values

nonisolated enum HeroText {

    static let unknown = "Unknown"

    private static let placeholders: Set<String> = [
        "", "-", "--", "null", "none", "n/a", "0 cm", "0 kg", "- lb", "0 lb", "no alter egos found.",
    ]

    /// Returns `nil` for "-", null, empty and zero values such as "0 cm".
    static func clean(_ raw: String?) -> String? {
        guard let text = raw?.trimmingCharacters(in: .whitespacesAndNewlines) else { return nil }
        return placeholders.contains(text.lowercased()) ? nil : text
    }

    /// The value to show on screen: the cleaned text or "Unknown".
    static func display(_ raw: String?) -> String {
        return clean(raw) ?? unknown
    }

    /// Joins the meaningful parts of a value list, e.g. ["6'8", "203 cm"] -> "203 cm · 6'8".
    static func display(_ values: [String]?) -> String {
        let parts = (values ?? []).reversed().compactMap { clean($0) }
        return parts.isEmpty ? unknown : parts.joined(separator: " · ")
    }

    /// Joins a list of names, e.g. aliases.
    static func displayList(_ values: [String]?) -> String {
        let parts = (values ?? []).compactMap { clean($0) }
        return parts.isEmpty ? unknown : parts.joined(separator: ", ")
    }
}

// MARK: - Values prepared for the UI

nonisolated enum Gender: Sendable {
    case male
    case female
    case unknown

    init(_ raw: String?) {
        switch HeroText.clean(raw)?.lowercased() {
        case "male": self = .male
        case "female": self = .female
        default: self = .unknown
        }
    }

    var title: String {
        switch self {
        case .male: return "Male"
        case .female: return "Female"
        case .unknown: return "Unknown gender"
        }
    }

    var symbolName: String {
        switch self {
        case .male: return "figure.stand"
        case .female: return "figure.stand.dress"
        case .unknown: return "questionmark"
        }
    }
}

nonisolated enum Alignment: Sendable {
    case good
    case bad
    case neutral
    case unknown

    init(_ raw: String?) {
        switch HeroText.clean(raw)?.lowercased() {
        case "good": self = .good
        case "bad": self = .bad
        case "neutral": self = .neutral
        default: self = .unknown
        }
    }

    var title: String {
        switch self {
        case .good: return "Hero"
        case .bad: return "Villain"
        case .neutral: return "Neutral"
        case .unknown: return "Unknown side"
        }
    }

    var symbolName: String {
        switch self {
        case .good: return "hand.thumbsup.fill"
        case .bad: return "flame.fill"
        case .neutral: return "circle.lefthalf.filled"
        case .unknown: return "questionmark.circle"
        }
    }
}

nonisolated struct PowerStat: Sendable {
    let title: String
    /// 0...100, `nil` when the API has no value.
    let value: Int?
}

nonisolated struct InfoRow: Sendable {
    let title: String
    let value: String
}

nonisolated extension Hero {

    var gender: Gender { Gender(appearance.gender) }

    var alignment: Alignment { Alignment(biography.alignment) }

    /// The best available image: large, then medium.
    var imageURL: URL? {
        let candidates = [images.lg, images.md]
        return candidates.compactMap { HeroText.clean($0) }.compactMap { URL(string: $0) }.first
    }

    /// Six power stats in a fixed order (matches the rows in the storyboard).
    var powerStats: [PowerStat] {
        return [
            PowerStat(title: "Intelligence", value: powerstats.intelligence),
            PowerStat(title: "Strength", value: powerstats.strength),
            PowerStat(title: "Speed", value: powerstats.speed),
            PowerStat(title: "Durability", value: powerstats.durability),
            PowerStat(title: "Power", value: powerstats.power),
            PowerStat(title: "Combat", value: powerstats.combat),
        ]
    }

    var totalPower: Int {
        return powerStats.compactMap(\.value).reduce(0, +)
    }

    var appearanceRows: [InfoRow] {
        return [
            InfoRow(title: "Gender", value: HeroText.display(appearance.gender)),
            InfoRow(title: "Race", value: HeroText.display(appearance.race)),
            InfoRow(title: "Height", value: HeroText.display(appearance.height)),
            InfoRow(title: "Weight", value: HeroText.display(appearance.weight)),
            InfoRow(title: "Eye color", value: HeroText.display(appearance.eyeColor)),
            InfoRow(title: "Hair color", value: HeroText.display(appearance.hairColor)),
        ]
    }

    var biographyRows: [InfoRow] {
        return [
            InfoRow(title: "Full name", value: HeroText.display(biography.fullName)),
            InfoRow(title: "Aliases", value: HeroText.displayList(biography.aliases)),
            InfoRow(title: "Place of birth", value: HeroText.display(biography.placeOfBirth)),
            InfoRow(title: "First appearance", value: HeroText.display(biography.firstAppearance)),
            InfoRow(title: "Publisher", value: HeroText.display(biography.publisher)),
            InfoRow(title: "Alter egos", value: HeroText.display(biography.alterEgos)),
        ]
    }

    var workRows: [InfoRow] {
        return [
            InfoRow(title: "Occupation", value: HeroText.display(work.occupation)),
            InfoRow(title: "Base", value: HeroText.display(work.base)),
            InfoRow(title: "Teams", value: HeroText.display(connections.groupAffiliation)),
            InfoRow(title: "Relatives", value: HeroText.display(connections.relatives)),
        ]
    }
}
