//
//  DependencyContainer.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 14/12/26.
//

import Foundation

protocol DependencyContainer {
    var audioService: AudioPlayerService { get }
    var hapticService: HapticFeedbackService { get }
    var calculateTipUseCase: CalculateTipUseCaseProtocol { get }
    var splitBillUseCase: SplitBillUseCaseProtocol { get }
}

final class DefaultDependencyContainer: DependencyContainer {
    lazy var audioService: AudioPlayerService = DefaultAudioPlayer()
    
    lazy var hapticService: HapticFeedbackService = DefaultHapticFeedbackService()
    
    lazy var calculateTipUseCase: CalculateTipUseCaseProtocol = CalculateTipUseCase()
    
    lazy var splitBillUseCase: SplitBillUseCaseProtocol = SplitBillUseCase()
}
