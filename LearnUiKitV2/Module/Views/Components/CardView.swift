//
//  CardView.swift
//  LearnUiKit
//
//  Created by Muhamad Alif Anwar on 19/07/25.
//

import Foundation
import UIKit

class CardView:UIView{
    
    private let leftLabel = UILabel()
    private let rightLabel = UILabel()
    
    init(
        leftText: String,
        rightText: String,
        backgroundColor: UIColor = .white,
        cornerRadius : CGFloat = 12,
        shadowColor : UIColor = .black,
        shadowOpacity : Float = 0.1,
        shadowOffset : CGSize = CGSize(width: 0, height: 2),
        shadowRadius : CGFloat = 4,
        horizontalPadding: CGFloat = 16,
        verticalPadding : CGFloat  = 12,
        leftColor: UIColor = .black,
        rightColor: UIColor = .darkGray,
        leftFont: UIFont = AppFont.bodyBold,
        rightFont: UIFont = .systemFont(ofSize: 16, weight: .semibold)
    ){
        
    
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        
        self.backgroundColor = backgroundColor
        self.layer.cornerRadius = cornerRadius
        self.layer.shadowColor = shadowColor.cgColor
        self.layer.shadowOpacity = shadowOpacity
        self.layer.shadowOffset = shadowOffset
        self.layer.shadowRadius = shadowRadius
        
        leftLabel.text = leftText
        leftLabel.font = leftFont
        leftLabel.textColor = leftColor
        
        rightLabel.text = rightText
        rightLabel.font = rightFont
        rightLabel.textColor = rightColor
        
//        disini setup padding
        setupLayout(horizontalPadding: horizontalPadding, verticalPadding:verticalPadding)

    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func setupLayout(horizontalPadding:CGFloat, verticalPadding:CGFloat){
        let hStack = UIStackView(arrangedSubviews: [leftLabel,rightLabel])
        hStack.axis = .horizontal
        hStack.alignment = .center
        hStack.distribution = .equalSpacing
        hStack.translatesAutoresizingMaskIntoConstraints = false
        
        
        addSubview(hStack)
        NSLayoutConstraint.activate([
            hStack.topAnchor.constraint(equalTo: topAnchor, constant: verticalPadding),
            hStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -verticalPadding),
            hStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: horizontalPadding),
            hStack.trailingAnchor.constraint(equalTo: trailingAnchor , constant: -horizontalPadding)
        ])
    }
    
    func setLeftText(_ text: String) {leftLabel.text = text}
    func setRightText(_ text: String) {rightLabel.text = text}
    
}
