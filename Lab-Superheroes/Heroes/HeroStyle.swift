//
//  HeroStyle.swift
//  Heroes
//
//  Colours for model values. Layout itself lives in Main.storyboard.
//

import UIKit

extension Gender {

    var color: UIColor {
        switch self {
        case .male: return .systemBlue
        case .female: return .systemPink
        case .unknown: return .systemGray
        }
    }
}

extension Alignment {

    var color: UIColor {
        switch self {
        case .good: return .systemGreen
        case .bad: return .systemRed
        case .neutral: return .systemOrange
        case .unknown: return .systemGray
        }
    }
}

enum PowerColor {

    /// Red for weak, orange for average, green for strong.
    static func color(for value: Int?) -> UIColor {
        guard let value else { return .systemGray }
        switch value {
        case ..<40: return .systemRed
        case ..<70: return .systemOrange
        default: return .systemGreen
        }
    }
}
