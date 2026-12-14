//
//  Result.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 10/10/24.
//

import Foundation

struct Result {
    let amountPerPerson: Double
    let totalBill: Double
    let totalTip: Double
    
    static let empty = Result(amountPerPerson: 0, totalBill: 0, totalTip: 0)
}
