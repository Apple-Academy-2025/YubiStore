//
//  NavigationTitleView.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 23/07/25.
//

import UIKit

class NavigationTitleView: UIStackView {
    
    var cartButton: UIButton!
    
    init(logoName: String, title: String) {
        super.init(frame: .zero)
        setupView(logoName: logoName, title: title)
    }
    
    required init(coder: NSCoder) {
        super.init(coder: coder)
        setupView(logoName: "logo", title: "YubiStore")
    }
    
    private func logoImageView(logo: String) -> UIImageView  {
        let logoImage = UIImageView(image: UIImage(named: logo))
        logoImage.contentMode = .scaleAspectFit
        logoImage.translatesAutoresizingMaskIntoConstraints = false
        logoImage.widthAnchor.constraint(equalToConstant: 24).isActive = true
        logoImage.heightAnchor.constraint(equalToConstant: 24).isActive = true
        return logoImage
    }
    
    private func titleView(title: String) -> UILabel {
        let logoTitle = UILabel()
        logoTitle.text = title
        logoTitle.font = UIFont.boldSystemFont(ofSize: 20)
        logoTitle.textAlignment = .left
        return logoTitle
    }
    
    private func setupView(logoName: String, title: String) {
        axis = .horizontal
        spacing = 8
        alignment = .center
        distribution = .fill
        
        // Logo
        let logoImage = logoImageView(logo: logoName)
        // Title
        let titleLabel = titleView(title: title)
        // Spacer agar cart icon di kanan
        let spacer = UIView()
        
        // Cart Button
        cartButton = UIButton(type: .system)
        cartButton.setImage(UIImage(systemName: "cart"), for: .normal)
        cartButton.tintColor = .black
        cartButton.translatesAutoresizingMaskIntoConstraints = false
        cartButton.widthAnchor.constraint(equalToConstant: 28).isActive = true
        cartButton.heightAnchor.constraint(equalToConstant: 28).isActive = true
        
        addArrangedSubview(logoImage)
        addArrangedSubview(titleLabel)
        addArrangedSubview(spacer)
        addArrangedSubview(cartButton)
        
        // Spacer mengisi ruang kosong
        spacer.setContentHuggingPriority(.defaultLow, for: .horizontal)
        titleLabel.setContentHuggingPriority(.defaultHigh, for: .horizontal)
    }
    
    // Buat lebar penuh
    override var intrinsicContentSize: CGSize {
        return CGSize(width: UIScreen.main.bounds.width - 32, height: 44)
    }
}
