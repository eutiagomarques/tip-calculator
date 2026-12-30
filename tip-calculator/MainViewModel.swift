//
//  MainViewModel.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 09/10/24.
//

import Combine
import CombineCocoa
import Foundation

class MainViewModel {
    
    struct Input {
        let billPublisher: AnyPublisher<Double, Never>
        let tipPublisher: AnyPublisher<Tip, Never>
        let splitPublisher: AnyPublisher<Int, Never>
        let clearButtonTapPublisher: AnyPublisher<Void, Never>
    }

    struct Output {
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
    
    func handler(input: Input) -> Output {
        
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
                
        return Output(
            updateViewPublisher: updateViewPublisher,
            resultCalculatorPublisher: resultCalculatorPublisher
        )
    }
}
