//
//  AppColor.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 14/12/26.
//

import UIKit

enum AppColor {
    // MARK: - Semantic Colors (Adaptive)
    static var background: UIColor {
        adaptive(light: warmBeige, dark: deepCharcoal)
    }
    
    static var surface: UIColor {
        adaptive(light: .white, dark: surfaceDark)
    }
    
    static var primary: UIColor {
        adaptive(light: forestGreen, dark: mintGreen)
    }
    
    static var secondary: UIColor {
        adaptive(light: mossGreen, dark: softMoss)
    }
    
    static var accent: UIColor {
        coralRed
    }
    
    static var textPrimary: UIColor {
        adaptive(light: charcoal, dark: offWhite)
    }
    
    static var textSecondary: UIColor {
        adaptive(light: gray, dark: lightGray)
    }
    
    static var separator: UIColor {
        adaptive(light: lightSeparator, dark: darkSeparator)
    }
    
    // MARK: - Raw Palette
    private static let warmBeige = UIColor(hex: 0xF2E8CF)
    private static let deepCharcoal = UIColor(hex: 0x1C1C1E)
    private static let surfaceDark = UIColor(hex: 0x2C2C2E)
    
    private static let forestGreen = UIColor(hex: 0x386641)
    private static let mintGreen = UIColor(hex: 0x6A994E)
    private static let mossGreen = UIColor(hex: 0x6A994E)
    private static let softMoss = UIColor(hex: 0x8AB661)
    
    private static let coralRed = UIColor(hex: 0xBC4749)
    
    private static let charcoal = UIColor(hex: 0x2D2D2D)
    private static let offWhite = UIColor(hex: 0xF5F5F7)
    private static let gray = UIColor(hex: 0x6C6C70)
    private static let lightGray = UIColor(hex: 0xAEAEB2)
    
    private static let lightSeparator = UIColor(hex: 0xE5E5EA)
    private static let darkSeparator = UIColor(hex: 0x38383A)
    
    // MARK: - Helper
    private static func adaptive(light: UIColor, dark: UIColor) -> UIColor {
        UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? dark : light
        }
    }
}

extension UIColor {
    convenience init(hex: Int, alpha: CGFloat = 1.0) {
        self.init(
            red: CGFloat((hex >> 16) & 0xFF) / 255.0,
            green: CGFloat((hex >> 8) & 0xFF) / 255.0,
            blue: CGFloat(hex & 0xFF) / 255.0,
            alpha: alpha
        )
    }
}
