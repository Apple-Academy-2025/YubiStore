//
//  ButtonSmallComp.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 22/07/25.
//


import UIKit

final class ButtonSmallComp: UIButton {
    
    // MARK: - Initializer
    init(title: String, color: UIColor, textColor: UIColor) {
        super.init(frame: .zero)
        setup(title: title, color: color, textColor:textColor)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup(title: "Button", color: .systemBlue, textColor: .white)
    }
    
    // MARK: - Setup
    private func setup(title: String, color:UIColor, textColor:UIColor) {
        setTitle(title, for: .normal)
        setTitleColor(textColor, for: .normal)
        backgroundColor = color
        layer.cornerRadius = 8
        titleLabel?.font = AppFont.bodyBold
        translatesAutoresizingMaskIntoConstraints = false
        
        // Default Height
        heightAnchor.constraint(equalToConstant: 50).isActive = true
        widthAnchor.constraint(equalToConstant: (UIScreen.main.bounds.width - 40)/3).isActive = true

        
        // Add simple animation feedback
        addTarget(self, action: #selector(didPressDown), for: [.touchDown, .touchDragEnter])
        addTarget(self, action: #selector(didRelease), for: [.touchUpInside, .touchCancel, .touchDragExit])
    }
    
    // MARK: - Press Animation
    @objc private func didPressDown() {
        UIView.animate(withDuration: 0.1) {
            self.alpha = 0.8
            self.transform = CGAffineTransform(scaleX: 0.98, y: 0.98)
        }
    }
    
    @objc private func didRelease() {
        UIView.animate(withDuration: 0.1) {
            self.alpha = 1.0
            self.transform = .identity
        }
    }
}
