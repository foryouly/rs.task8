//
//  PalletteButton.swift
//  project2
//
//  Created by ilya on 11/11/25.
//

import UIKit



class PalletteButton: UIButton {
    weak var delegate: PalletteButtonDelegate?
    var isLast: Bool = false
    private (set) var color: UIColor
    private var isTapped: Bool = false
    private var smallConstraints: [NSLayoutConstraint] = []
    private var bigConstraints: [NSLayoutConstraint] = []
    private lazy var viewInsideButton: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = color
        view.layer.cornerRadius = 6.0
        view.isUserInteractionEnabled = false
        return view
    } ()
    
    init(color: UIColor) {
        self.color = color
        super.init(frame: .zero)
        settupButton()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func settupButton() {
        layer.shadowOpacity = 1.0
        layer.shadowRadius = 1.0
        layer.masksToBounds = false
        layer.shadowOffset = .zero
        layer.cornerRadius = 6.0
        backgroundColor = .white
        translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(viewInsideButton)
        setupConstraints()
        NSLayoutConstraint.activate(smallConstraints)
        addTarget(self, action: #selector(changeCondition), for: .touchUpInside)
    }
    
    private func setupConstraints() {
        let smallHeight = viewInsideButton.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.6)
        let bigHeight = viewInsideButton.heightAnchor.constraint(equalTo:  heightAnchor, multiplier: 0.9)
        
        let smallWidth = viewInsideButton.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.6)
        let bigWidth = viewInsideButton.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.9)
        
        let centerXConstraint = viewInsideButton.centerXAnchor.constraint(equalTo: centerXAnchor)
        let centerYConstaraint = viewInsideButton.centerYAnchor.constraint(equalTo: centerYAnchor)
        
        smallConstraints = [smallWidth, smallHeight, centerXConstraint, centerYConstaraint]
        bigConstraints = [bigWidth, bigHeight, centerXConstraint, centerYConstaraint]
    }
    
    private func animateButton() {
        
        if isTapped == false {
            NSLayoutConstraint.deactivate(bigConstraints)
            NSLayoutConstraint.activate(smallConstraints)
        } else {
            NSLayoutConstraint.deactivate(smallConstraints)
            NSLayoutConstraint.activate(bigConstraints)
        }
        UIView.animate(withDuration: 0.3) {
            self.layoutIfNeeded()
        }
    }
    
    @objc private func changeCondition() {
        if isTapped == false {
            delegate?.buttonTapped(self)
        } else {
            delegate?.buttonUnTapped(self)
        }
        isTapped.toggle()
        animateButton()
    }
    
    func resetButton() {
        guard isTapped == true else { return }
        isTapped = false
        animateButton()
    }
}
