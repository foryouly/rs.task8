//
//  Button.swift
//  project2
//
//  Created by ilya on 6/11/25.
//

import UIKit

class Button: UIButton {
    
    override init(frame: CGRect = .zero) {
        super .init(frame: frame)
        setupAppearance()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupAppearance() {
        setTitleColor(.lLightGreenSea, for: .normal)
        backgroundColor = .white
        layer.cornerRadius = 10
        titleLabel?.font = .systemFont(ofSize: 18)
        contentEdgeInsets = UIEdgeInsets(top: 5, left: 21, bottom: 5, right: 21)
        layer.shadowRadius = 1.0
        layer.shadowColor = UIColor.customBlack.cgColor
        layer.shadowOpacity = 1.0
        layer.shadowOffset = .zero
    }
    
    override var isHighlighted: Bool {
        didSet {
            layer.shadowColor = isHighlighted
                ? UIColor.lLightGreenSea.cgColor
                : UIColor.customBlack.cgColor
            
            layer.shadowRadius = isHighlighted
                ? 2.0
                : 1.0
        }
    }
    
    override var isEnabled: Bool {
        didSet {
            self.alpha = isEnabled
            ? 1.0
            : 0.5
        }
    }
}
