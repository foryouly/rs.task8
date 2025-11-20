//
//  Timer.swift
//  project2
//
//  Created by ilya on 6/11/25.
//

import UIKit

class TimerController: ModalViewController {
    var timeValue: ((String) -> Void)?
    
    private lazy var saveButton: Button = {
        let button = Button()
        button.setTitle("Save", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)
        return button
    } ()
    
    private lazy var slider: UISlider = {
        let slider = UISlider()
        slider.minimumValue = 1.0
        slider.maximumValue = 5.0
        slider.value = 1.0
        slider.tintColor = .lLightGreenSea
        slider.addTarget(self, action: #selector(sliderIsChanging(_:)), for: .valueChanged)
        slider.translatesAutoresizingMaskIntoConstraints = false
        return slider
    } ()
    
    private lazy var leftLabel: UILabel = {
        let label = UILabel()
        label.text = "1.0"
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    } ()
    
    private lazy var rightLabel: UILabel = {
        let label = UILabel()
        label.text = "5.0"
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    } ()
    
    private lazy var currentLabel: UILabel = {
        let label = UILabel()
        label.text = "1.00"
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    } ()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        contentView.addSubview(saveButton)
        contentView.addSubview(slider)
        contentView.addSubview(rightLabel)
        contentView.addSubview(leftLabel)
        contentView.addSubview(currentLabel)
        setupConstraints()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            saveButton.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 20),
            saveButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            
            slider.topAnchor.constraint(equalTo: saveButton.bottomAnchor, constant: 30),
            slider.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 80),
            slider.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -80),
            
            rightLabel.topAnchor.constraint(equalTo: slider.topAnchor),
            rightLabel.leadingAnchor.constraint(equalTo: slider.trailingAnchor, constant: 30),
            
            leftLabel.topAnchor.constraint(equalTo: slider.topAnchor),
            leftLabel.trailingAnchor.constraint(equalTo: slider.leadingAnchor, constant: -30),
            
            currentLabel.centerXAnchor.constraint(equalTo: slider.centerXAnchor),
            currentLabel.topAnchor.constraint(equalTo: slider.bottomAnchor, constant: 30)
        ])
    }
}

extension TimerController {
    @objc private func sliderIsChanging(_ sender: UISlider) {
        currentLabel.text = String(format: "%.2f",  sender.value)
    }
    
    @objc private func saveTapped() {
        if let time = currentLabel.text {
            timeValue?(time)
            dismiss(animated: true)
        }
    }
}
