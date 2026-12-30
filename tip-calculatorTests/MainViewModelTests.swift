//
//  MainViewModelTests.swift
//  tip-calculatorTests
//
//  Created by Tiago de Souza Marques on 14/12/26.
//

import XCTest
import Combine
@testable import tip_calculator

final class MainViewModelTests: XCTestCase {
    
    var sut: MainViewModel!
    var mockAudioService: MockAudioService!
    var calculateTipUseCase: CalculateTipUseCase!
    var splitBillUseCase: SplitBillUseCase!
    var cancellables: Set<AnyCancellable>!
    
    override func setUp() {
        super.setUp()
        mockAudioService = MockAudioService()
        calculateTipUseCase = CalculateTipUseCase()
        splitBillUseCase = SplitBillUseCase()
        sut = MainViewModel(
            audioPlayer: mockAudioService,
            calculateTipUseCase: calculateTipUseCase,
            splitBillUseCase: splitBillUseCase
        )
        cancellables = []
    }
    
    override func tearDown() {
        sut = nil
        mockAudioService = nil
        calculateTipUseCase = nil
        splitBillUseCase = nil
        cancellables = nil
        super.tearDown()
    }
    
    func testViewModel_calculatesCorrectResult() throws {
        let expectation = expectation(description: "Result calculation")
        
        let billSubject = PassthroughSubject<Double, Never>()
        let tipSubject = PassthroughSubject<Tip, Never>()
        let splitSubject = PassthroughSubject<Int, Never>()
        let clearTapSubject = PassthroughSubject<Void, Never>()
        
        let input = MainViewModel.inputPublisher(
            billPublisher: billSubject.eraseToAnyPublisher(),
            tipPublisher: tipSubject.eraseToAnyPublisher(),
            splitPublisher: splitSubject.eraseToAnyPublisher(),
            clearButtonTapPublisher: clearTapSubject.eraseToAnyPublisher()
        )
        
        let output = sut.handler(input: input)
        
        var receivedResult: Result?
        
        output.updateViewPublisher.sink { result in
            receivedResult = result
            expectation.fulfill()
        }.store(in: &cancellables)
        
        billSubject.send(100)
        tipSubject.send(.tenPercent)
        splitSubject.send(2)
        
        waitForExpectations(timeout: 1)
        
        let result = try XCTUnwrap(receivedResult)
        XCTAssertEqual(result.totalTip, 10, accuracy: 0.01)
        XCTAssertEqual(result.totalBill, 110, accuracy: 0.01)
        XCTAssertEqual(result.amountPerPerson, 55, accuracy: 0.01)
    }
    
    func testViewModel_clearTapTriggersAudio() {
        let expectation = expectation(description: "Audio plays on clear tap")
        
        let billSubject = PassthroughSubject<Double, Never>()
        let tipSubject = PassthroughSubject<Tip, Never>()
        let splitSubject = PassthroughSubject<Int, Never>()
        let clearTapSubject = PassthroughSubject<Void, Never>()
        
        let input = MainViewModel.inputPublisher(
            billPublisher: billSubject.eraseToAnyPublisher(),
            tipPublisher: tipSubject.eraseToAnyPublisher(),
            splitPublisher: splitSubject.eraseToAnyPublisher(),
            clearButtonTapPublisher: clearTapSubject.eraseToAnyPublisher()
        )
        
        let output = sut.handler(input: input)
        
        output.resultCalculatorPublisher.sink { _ in
            expectation.fulfill()
        }.store(in: &cancellables)
        
        clearTapSubject.send()
        
        waitForExpectations(timeout: 1)
        
        XCTAssertTrue(mockAudioService.playWasCalled)
    }
}

// MARK: - Mocks

final class MockAudioService: AudioPlayerService {
    var playWasCalled = false
    
    func play() {
        playWasCalled = true
    }
}
