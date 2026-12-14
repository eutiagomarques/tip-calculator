//
//  MainViewModel.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 09/10/24.
//

import Foundation
import Combine
import CombineCocoa

class MainViewModel {
    
    struct inputPublisher {
        let billPublisher: AnyPublisher<Double, Never>
        let tipPublisher: AnyPublisher<Tip, Never>
        let splitPublisher: AnyPublisher<Int, Never>
        let clearButtonTapPublisher: AnyPublisher<Void, Never>
    }

    struct outputPublisher {
        let updateViewPublisher: AnyPublisher<Result, Never>
        let resultCalculatorPublisher: AnyPublisher<Void, Never>
    }
    
    private let audioPlayerService: AudioPlayerService
    private let calculateTipUseCase: CalculateTipUseCaseProtocol
    private let splitBillUseCase: SplitBillUseCaseProtocol
    
    init(
        audioPlayer: AudioPlayerService,
        calculateTipUseCase: CalculateTipUseCaseProtocol,
        splitBillUseCase: SplitBillUseCaseProtocol
    ) {
        self.audioPlayerService = audioPlayer
        self.calculateTipUseCase = calculateTipUseCase
        self.splitBillUseCase = splitBillUseCase
    }
    
    func handler(input: inputPublisher) -> outputPublisher {
        
        let updateViewPublisher = Publishers.CombineLatest3(
            input.billPublisher,
            input.tipPublisher,
            input.splitPublisher)
            .map { [weak self] bill, tip, split -> Result in
                guard let self = self else { return Result.empty }
                
                let totalTip = self.calculateTipUseCase.execute(bill: bill, tip: tip)
                let totalBill = bill + totalTip
                let amountPerPerson = self.splitBillUseCase.execute(
                    totalBill: totalBill,
                    numberOfPeople: split
                )
                
                return Result(
                    amountPerPerson: amountPerPerson,
                    totalBill: totalBill,
                    totalTip: totalTip
                )
            }.eraseToAnyPublisher()
        
        let resultCalculatorPublisher = input.clearButtonTapPublisher
            .handleEvents(receiveOutput: { [weak self] in
                self?.audioPlayerService.play()
            })
            .flatMap { Just($0) }
            .eraseToAnyPublisher()
                
        return outputPublisher(
            updateViewPublisher: updateViewPublisher,
            resultCalculatorPublisher: resultCalculatorPublisher
        )
    }
}
