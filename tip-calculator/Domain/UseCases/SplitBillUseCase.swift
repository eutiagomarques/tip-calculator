//
//  SplitBillUseCase.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 14/12/26.
//

import Foundation

protocol SplitBillUseCaseProtocol {
    func execute(totalBill: Double, numberOfPeople: Int) -> Double
}

final class SplitBillUseCase: SplitBillUseCaseProtocol {
    func execute(totalBill: Double, numberOfPeople: Int) -> Double {
        guard numberOfPeople > 0 else { return 0 }
        return totalBill / Double(numberOfPeople)
    }
}
