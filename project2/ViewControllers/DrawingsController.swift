//
//  Drawings.swift
//  project2
//
//  Created by ilya on 6/11/25.
//

import UIKit

class DrawingsController: UIViewController {
    var titileOfDraw: ((String) -> Void)?
    
    private lazy var planet: Button = {
        let planet = Button()
        planet.setTitle("Planet", for: .normal)
        planet.translatesAutoresizingMaskIntoConstraints = false
        planet.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)
        return planet
    } ()
    
    private lazy var head: Button = {
        let head = Button()
        head.setTitle("Head", for: .normal)
        head.translatesAutoresizingMaskIntoConstraints = false
        head.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)
        return head
    } ()
    
    private lazy var tree: Button = {
        let tree = Button()
        tree.setTitle("Tree", for: .normal)
        tree.translatesAutoresizingMaskIntoConstraints = false
        tree.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)
        return tree
    } ()
    
    private lazy var landscape: Button = {
        let landscape = Button()
        landscape.setTitle("Landscape", for: .normal)
        landscape.translatesAutoresizingMaskIntoConstraints = false
        landscape.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)
        return landscape
    } ()
    
    private lazy var stackview: UIStackView = {
        let stackview = UIStackView()
        stackview.axis = .vertical
        stackview.spacing = 15
        stackview.addArrangedSubview(planet)
        stackview.addArrangedSubview(head)
        stackview.addArrangedSubview(tree)
        stackview.addArrangedSubview(landscape)
        stackview.translatesAutoresizingMaskIntoConstraints = false
        return stackview
    } ()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Drawings"
        view.backgroundColor = .white
        view.addSubview(stackview)
        NSLayoutConstraint.activate([
            stackview.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60),
            stackview.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.5),
            stackview.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])
    }
    
    @objc private func buttonTapped(_ sender: UIButton) {
        if let text = sender.title(for: .normal) {
            titileOfDraw?(text)
        }
        self.navigationController?.popViewController(animated: true)
    }
}
