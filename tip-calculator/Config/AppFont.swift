//
//  AppFont.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 14/12/26.
//

import UIKit

enum AppFont {
    case largeTitle
    case title
    case headline
    case body
    case callout
    case caption
    
    // MARK: - Font Configuration
    private var textStyle: UIFont.TextStyle {
        switch self {
        case .largeTitle: return .largeTitle
        case .title: return .title1
        case .headline: return .headline
        case .body: return .body
        case .callout: return .callout
        case .caption: return .caption1
        }
    }
    
    private var weight: UIFont.Weight {
        switch self {
        case .largeTitle: return .bold
        case .title: return .semibold
        case .headline: return .semibold
        case .body: return .regular
        case .callout: return .medium
        case .caption: return .regular
        }
    }
    
    // MARK: - Scaled Font (Dynamic Type Support)
    func scaled() -> UIFont {
        let font = UIFont.systemFont(ofSize: baseSize, weight: weight)
        return UIFontMetrics(forTextStyle: textStyle).scaledFont(for: font)
    }
    
    private var baseSize: CGFloat {
        switch self {
        case .largeTitle: return 34
        case .title: return 28
        case .headline: return 20
        case .body: return 17
        case .callout: return 16
        case .caption: return 13
        }
    }
}

// MARK: - Legacy ThemeFont Compatibility
struct ThemeFont {
    static func bold(ofSize size: CGFloat) -> UIFont {
        UIFont.systemFont(ofSize: size, weight: .bold)
    }
    
    static func demiBold(ofSize size: CGFloat) -> UIFont {
        UIFont.systemFont(ofSize: size, weight: .semibold)
    }
    
    static func regular(ofSize size: CGFloat) -> UIFont {
        UIFont.systemFont(ofSize: size, weight: .regular)
    }
}
