//
//  HapticFeedbackService.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 14/12/26.
//

import UIKit

protocol HapticFeedbackService {
    func lightImpact()
    func mediumImpact()
    func heavyImpact()
    func selectionChanged()
    func notificationOccurred(_ type: UINotificationFeedbackGenerator.FeedbackType)
}

final class DefaultHapticFeedbackService: HapticFeedbackService {
    
    private let lightGenerator = UIImpactFeedbackGenerator(style: .light)
    private let mediumGenerator = UIImpactFeedbackGenerator(style: .medium)
    private let heavyGenerator = UIImpactFeedbackGenerator(style: .heavy)
    private let selectionGenerator = UISelectionFeedbackGenerator()
    private let notificationGenerator = UINotificationFeedbackGenerator()
    
    init() {
        lightGenerator.prepare()
        mediumGenerator.prepare()
        heavyGenerator.prepare()
        selectionGenerator.prepare()
        notificationGenerator.prepare()
    }
    
    func lightImpact() {
        lightGenerator.impactOccurred()
    }
    
    func mediumImpact() {
        mediumGenerator.impactOccurred()
    }
    
    func heavyImpact() {
        heavyGenerator.impactOccurred()
    }
    
    func selectionChanged() {
        selectionGenerator.selectionChanged()
    }
    
    func notificationOccurred(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        notificationGenerator.notificationOccurred(type)
    }
}
