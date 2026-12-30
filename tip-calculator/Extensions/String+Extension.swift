//
//  String+Extension.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 10/10/24.
//

import Foundation

extension String {
    func toDouble() -> Double? {
        // The decimal pad types "," in locales such as pt-BR
        Double(replacingOccurrences(of: ",", with: "."))
    }
}
