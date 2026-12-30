//
//  ResultView.swift
//  tip-calculator
//
//  Created by Tiago de Souza Marques on 09/07/24.
//

import UIKit

class ResultView: UIView {
    
    private let headerLabel: UILabel = {
        LabelFactory.build(text: "Total p/ pessoa", font: ThemeFont.demiBold(ofSize: 18))
    }()
    
    private let amountPerPersonLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        let text = NSMutableAttributedString(
            string: "R$0,00",
            attributes: [.font: ThemeFont.bold(ofSize: 48)])
        text.addAttributes([.font: ThemeFont.bold(ofSize: 24)], range: NSRange(location: 0, length: 2))
        label.attributedText = text
        label.textColor = AppColor.primary
        return label
    }()
    
    private let separatorView: UIView = {
        let view = UIView()
        view.backgroundColor = AppColor.accent
       return view
    }()
    
    private let totalBillView: AmountView = {
        return AmountView(title: "Conta", textAlignment: .left)
    }()
    
    private let totalTipView: AmountView = {
        return AmountView(title: "Serviço", textAlignment: .right)
    }()
    
    private lazy var vStackView: UIStackView = {
       let stackView = UIStackView(arrangedSubviews: [
        headerLabel,
        amountPerPersonLabel,
        separatorView,
        hStackView
       ])
        stackView.axis = .vertical
        stackView.spacing = 8
        return stackView
    }()
    
    private lazy var hStackView: UIStackView = {
       let stackView = UIStackView(arrangedSubviews: [
        totalBillView,
        UIView(),
        totalTipView
       ])
        stackView.axis = .horizontal
        stackView.distribution = .fill
        return stackView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        makeLayout()
        makeHierarchy()
        makeConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func makeLayout() {
        backgroundColor = AppColor.surface
        addShadow(
            offSet: CGSize(width: 0, height: 3),
            color: .black,
            radius: 12.0,
            opacity: 0.2
        )
    }
    
    private func makeHierarchy() {
        addSubview(vStackView)
    }
    
    private func makeConstraints() {
        vStackView.snp.makeConstraints { make in
            make.leading.equalTo(snp.leading).offset(24)
            make.trailing.equalTo(snp.trailing).offset(-24)
            make.bottom.equalTo(snp.bottom).offset(-24)
            make.top.equalTo(snp.top).offset(24)
        }
        
        separatorView.snp.makeConstraints { make in
            make.height.equalTo(2)
        }
    }
    
    func handler(result: Result) {
        let text = NSMutableAttributedString(
            string: result.amountPerPerson.currencyFormat,
            attributes: [.font: ThemeFont.bold(ofSize: 48)])
        text.addAttributes([.font: ThemeFont.bold(ofSize: 24)], range: NSRange(location: 0, length: 2))
        amountPerPersonLabel.attributedText = text
        
        totalBillView.handler(value: result.totalBill)
        totalTipView.handler(value: result.totalTip)
    }
}
