//
//  CalculateTipUseCase.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 14/12/26.
//

import Foundation

protocol CalculateTipUseCaseProtocol {
    func execute(bill: Double, tip: Tip) -> Double
}

final class CalculateTipUseCase: CalculateTipUseCaseProtocol {
    func execute(bill: Double, tip: Tip) -> Double {
        switch tip {
        case .none:
            return 0
        case .tenPercent:
            return bill * 0.10
        case .fifteenPercent:
            return bill * 0.15
        case .twentyPercent:
            return bill * 0.20
        case .custom(let value):
            let percentage = Double(value) / 100
            return bill * percentage
        }
    }
}
