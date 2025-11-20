//
//  PalletteController.swift
//  project2
//
//  Created by ilya on 11/11/25.
//

import UIKit

protocol PalletteButtonDelegate: AnyObject {
    func buttonTapped(_ button: PalletteButton)
    func buttonUnTapped(_ button: PalletteButton)
}

class PalletteController: ModalViewController, PalletteButtonDelegate {
    var currentColors: (([UIColor]) -> Void)?
    private var colorsGroupUp: [UIColor] = [.palRed, .palDarkBlue, .palLightGreen, .palGrey, .palPurple, .palOrange]
    private var colorsGroupDown: [UIColor] = [.palYellow, .palLightBlue, .palPink, .palNightGreen, .palDarkGreen, .palBrown]
    private var buttonsSelected: [PalletteButton] = []
    private lazy var stackViewUp: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 10
        stackView.distribution = .fillEqually
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    private lazy var stackViewDown: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 10
        stackView.distribution = .fillEqually
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    private lazy var saveButton: Button = {
        let button = Button()
        button.setTitle("Save", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(saveTupped), for: .touchUpInside)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        addSubviews()
        createStackView(colorsGroupUp, stackViewUp)
        createStackView(colorsGroupDown, stackViewDown)
        setupConstraints()
        
    }
    
    func buttonTapped(_ button: PalletteButton) {
        if buttonsSelected.count == 3 {
            if let button = buttonsSelected.first {
                button.resetButton()
            }
        }
        UIView.animate(withDuration: 0.4) {[self] in
            contentView.backgroundColor = button.color
        } completion: { [self] _  in
            UIView.animate(withDuration: 0.2) { [self] in
                contentView.backgroundColor = .white
            }
        }
        buttonsSelected.append(button)
        removeButtons()
    }
    
    func buttonUnTapped(_ button: PalletteButton) {
        buttonsSelected.removeAll{$0 == button}
    }
}

extension PalletteController {
    private func createButton(_ color: UIColor) -> PalletteButton {
        let button = PalletteButton(color: color)
        button.delegate = self
        return button
    }
    
    private func createStackView(_ coloursGroup: [UIColor], _ stackView: UIStackView) {
        for col in coloursGroup {
            stackView.addArrangedSubview(createButton(col))
        }
    }
    
    private func removeButtons() {
        if buttonsSelected.count > 3 {
            buttonsSelected.remove(at: 0)
        }
    }
}

extension PalletteController {
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            stackViewUp.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            stackViewUp.centerYAnchor.constraint(equalTo: contentView.centerYAnchor, constant: -50),
            stackViewUp.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            stackViewUp.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.06),
            
            stackViewDown.centerYAnchor.constraint(equalTo: stackViewUp.centerYAnchor, constant: 70),
            stackViewDown.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            stackViewDown.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            stackViewDown.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.06),
            
            saveButton.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 20),
            saveButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),

        ])
    }
    
    private func addSubviews() {
        contentView.addSubview(stackViewUp)
        contentView.addSubview(stackViewDown)
        contentView.addSubview(saveButton)
    }
    
    @objc private func saveTupped() {
        let selectedColors = buttonsSelected.map { $0.color }
        currentColors?(selectedColors)
        dismiss(animated: true)
    }
}
