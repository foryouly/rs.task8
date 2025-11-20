//
//  ModalViewController.swift
//  project2
//
//  Created by ilya on 11/11/25.
//

import UIKit

class ModalViewController: UIViewController {
    
    private let shadowView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowRadius = 10
        view.layer.shadowOpacity = 0.5
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    let contentView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 40
        view.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear
        view.addSubview(shadowView)
        shadowView.addSubview(contentView)
        setupGesture()
        
        NSLayoutConstraint.activate([
            shadowView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            shadowView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            shadowView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            shadowView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.5),
            
            contentView.topAnchor.constraint(equalTo: shadowView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: shadowView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: shadowView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: shadowView.bottomAnchor)
        ])
    }
    
    private func setupGesture() {
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(movingSwipe(_:)))
        contentView.addGestureRecognizer(panGesture)
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(tapOutOfSwipe(_:)))
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc private func movingSwipe(_ sender: UIPanGestureRecognizer) {
        let translation = sender.translation(in: view)
        
        switch sender.state {
        case .began:
            break
        case .changed:
            contentView.transform = CGAffineTransform(translationX: 0, y: max(0, translation.y))
        case .ended, .cancelled:
            let velocity = sender.velocity(in: view)
            let currentTranslation = translation.y
            let swipeHeight = contentView.frame.height
            let shouldDismiss = currentTranslation > swipeHeight * 0.3 || velocity.y > 500
            if shouldDismiss {
                UIView.animate(withDuration: 0.3, delay: 0) {
                    self.contentView.transform = CGAffineTransform(translationX: 0, y: self.view.frame.height)
                } completion: { _ in
                    self.dismiss(animated: false)
                }
            } else {
                UIView.animate(withDuration: 0.5, delay: 0) {
                    self.contentView.transform = .identity
                }
            }
        default:
            break
        }
    }
    
    @objc private func tapOutOfSwipe(_ sender: UITapGestureRecognizer) {
        let location = sender.location(in: view)
        if location.y < contentView.frame.height {
            dismiss(animated: true)
        }
    }
}
