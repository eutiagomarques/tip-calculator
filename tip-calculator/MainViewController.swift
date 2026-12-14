//
//  MainViewController.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 09/07/24.
//

import UIKit
import SnapKit
import Combine
import CombineCocoa

class MainViewController: UIViewController {
    
    private let viewModel: MainViewModel
    
    private let logoView = LogoView()
    private let resultView = ResultView()
    private let billInputView = BillInputView()
    private let tipInputView = TipInputView()
    private let splitInputView = SplitInputView()
    
    private lazy var clearButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Limpar", for: .normal)
        button.titleLabel?.font = ThemeFont.demiBold(ofSize: 18)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = AppColor.accent
        button.layer.cornerRadius = 12
        return button
    }()
    
    private var cancellables = Set<AnyCancellable>()
    
    private lazy var viewTapPublisher: AnyPublisher<Void, Never> = {
        let tapGesture = UITapGestureRecognizer(target: self, action: nil)
        view.addGestureRecognizer(tapGesture)
        return tapGesture.tapPublisher.flatMap { _ in
            Just(())
        }.eraseToAnyPublisher()
    }()
    
    private lazy var clearButtonTapPublisher: AnyPublisher<Void, Never> = {
        clearButton.tapPublisher.flatMap { _ in
            Just(())
        }.eraseToAnyPublisher()
    }()
    
    private lazy var mainStackView: UIStackView = {
       let stackView = UIStackView(arrangedSubviews: [
            logoView,
            resultView,
            billInputView,
            tipInputView,
            splitInputView,
            clearButton
       ])
        
        stackView.axis = .vertical
        stackView.spacing = 24
        return stackView
    }()
    
    init(viewModel: MainViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        makeLayout()
        makeHierarchy()
        makeConstraints()
        makeBinds()
        makeObserve()
    }
    
    private func makeBinds() {
        
        let inputPublisher = MainViewModel.inputPublisher(
            billPublisher: billInputView.valuePublisher,
            tipPublisher: tipInputView.valuePublisher,
            splitPublisher: splitInputView.valuePublisher,
            clearButtonTapPublisher: clearButtonTapPublisher
        )
        
        let outputPublisher = viewModel.handler(input: inputPublisher)
        
        outputPublisher.updateViewPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] result in
                UIView.animate(withDuration: 0.3, delay: 0, options: .curveEaseOut) {
                    self?.resultView.handler(result: result)
                    self?.resultView.alpha = 1.0
                }
            }
            .store(in: &cancellables)
        
        outputPublisher.resultCalculatorPublisher.sink { [weak self] _ in
            guard let self = self else { return }
            billInputView.reset()
            tipInputView.reset()
            splitInputView.reset()
        }.store(in: &cancellables)
    }
    
    private func makeObserve() {
        viewTapPublisher.sink { [unowned self] _ in
            view.endEditing(true)
        }.store(in: &cancellables)
    }
    
    private func makeLayout() {
        view.backgroundColor = AppColor.background
    }
    
    private func makeHierarchy() {
        view.addSubview(mainStackView)
    }
    
    private func makeConstraints() {
        
        mainStackView.snp.makeConstraints { make in
            make.leading.equalTo(view.snp_leadingMargin).offset(16)
            make.trailing.equalTo(view.snp_trailingMargin).offset(-16)
            make.bottom.equalTo(view.snp_bottomMargin).offset(-16)
            make.top.equalTo(view.snp_topMargin).offset(24)
        }
        
        logoView.snp.makeConstraints { make in
            make.height.equalTo(48)
        }
        
        resultView.snp.makeConstraints { make in
            make.height.equalTo(200)
        }
        
        billInputView.snp.makeConstraints { make in
            make.height.equalTo(56)
        }
        
        tipInputView.snp.makeConstraints { make in
            make.height.equalTo(110)
        }
        
        splitInputView.snp.makeConstraints { make in
            make.height.equalTo(56)
        }
        
        clearButton.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
    }
}
