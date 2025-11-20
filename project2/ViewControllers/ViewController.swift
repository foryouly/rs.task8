//
//  ViewController.swift
//  project2
//
//  Created by ilya on 5/11/25.
//

import UIKit

class ViewController: UIViewController {
    private var timeOfDrawing: String = "1"
    private var colorsForDraw: [UIColor] = [.black, .black, .black]
    private var titleForDraw: String = "Head"
    private var dictionary: [String: DrawingTemplate] = [
        "Head": HumanDrawing(),
        "Landscape": LandscapeDrawing(),
        "Planet": PlanetDrawing(),
        "Tree": TreeDrawing()
    ]
    private var drawButtonStartCondition: Bool = true
    private var shareButtonStartCondition:Bool = true

    private lazy var palleteButton: Button = {
        let button = Button()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Open Palette", for: .normal)
        button.addTarget(self, action: #selector(showPallette), for: .touchUpInside)
        return button
    }()
    
    private lazy var drawButton: Button = {
        let button = Button()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Draw", for: .normal)
        button.addTarget(self, action: #selector(drawTapped(_:)), for: .touchUpInside)
        return button
    }()
    
    private lazy var timerButton: Button = {
        let button = Button()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Open Timer", for: .normal)
        button.addTarget(self, action: #selector(showTimer), for: .touchUpInside)
        return button
    }()
    
    private lazy var shareButton: Button = {
        let button = Button()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Share", for: .normal)
        button.addTarget(self, action: #selector(shareTapped), for: .touchUpInside)
        button.isEnabled = false
        return button
    }()
    
    private lazy var canvasView: Canvas = {
        let view = Canvas()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupAppearance()
        setupConstaints()
    }
}

extension ViewController {
    private func setupConstaints() {
        NSLayoutConstraint.activate([
            palleteButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            palleteButton.topAnchor.constraint(equalTo: canvasView.bottomAnchor, constant: 40),
            palleteButton.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.05),
                
            drawButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            drawButton.topAnchor.constraint(equalTo: canvasView.bottomAnchor, constant: 40),
            drawButton.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.05),
                
            timerButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            timerButton.topAnchor.constraint(equalTo: palleteButton.bottomAnchor, constant: 20),
            timerButton.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.05),
                
            shareButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            shareButton.topAnchor.constraint(equalTo: drawButton.bottomAnchor, constant: 20),
            shareButton.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.05),
            
            canvasView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            canvasView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            canvasView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            canvasView.heightAnchor.constraint(equalTo: canvasView.widthAnchor)
        ])
    }
    
    private func setupAppearance() {
        view.addSubview(palleteButton)
        view.addSubview(timerButton)
        view.addSubview(drawButton)
        view.addSubview(shareButton)
        view.addSubview(canvasView)
        setupNavgatitionBar()
    }
}

extension ViewController {
    private func setupNavgatitionBar() {
        self.title = "Artist"
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Drawings",
                                                                 style: .plain,
                                                                 target: self,
                                                                 action: #selector(drawingsBar)
                                                                 )
        
    }
    
    @objc private func drawingsBar() {
        let drawingController = DrawingsController()
                self.navigationController?.pushViewController(drawingController, animated: false)
        drawingController.titileOfDraw = { [weak self ] text in
            self?.titleForDraw = text
            print(self?.titleForDraw)
        }
    }
}

extension ViewController {
    @objc private func showModal (_ modalVc: UIViewController) {
        let navController = UINavigationController(rootViewController: modalVc)
        navController.modalPresentationStyle = .overCurrentContext
        navController.modalTransitionStyle = .coverVertical
        if let sheet = navController.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        present(navController, animated: true)
    }
    
    @objc private func showPallette() {
        let modalVc = PalletteController()
        modalVc.currentColors = { [weak self] selectedColors in
            self?.colorsForDraw = selectedColors
        }
        showModal(modalVc)
    }
    
    @objc private func showTimer() {
        let modalVc = TimerController()
        modalVc.timeValue = { [weak self] time in
               self?.timeOfDrawing = time
           }
        showModal(modalVc)
    }
}

extension ViewController {
    @objc private func drawTapped(_ sender: Button) {
        if drawButtonStartCondition == true {
        sender.setTitle("Reset", for: .normal)
        timerButton.isEnabled = false
        palleteButton.isEnabled = false
        createDraw()
        shareButton.isEnabled = true
        drawButtonStartCondition.toggle()

        } else {
            sender.setTitle("Draw", for: .normal)
            timerButton.isEnabled = true
            palleteButton.isEnabled = true
            canvasView.clearCanvas()
            shareButton.isEnabled = false
            drawButtonStartCondition.toggle()
            
        }
    }
    
    private func createDraw() {
        guard let template = dictionary[titleForDraw] else { return }
        if let duration = Double(timeOfDrawing) {
            canvasView.draw(template: template, colors: colorsForDraw, duration: duration)
        }
    }
    
    private func swapCondition() {
        
    }
}

extension ViewController {
    @objc private func shareTapped() {
        showAlert()
    }
    
    func showAlert() {
        let alertController = UIAlertController(title: "RSSchool_T8 Wuold like to Add to your Photos ", message: "This application need access to your library to save image", preferredStyle: .alert)
        let dontAllow = UIAlertAction(title: "Dont allow", style: .default) { (action) in

        }
        let ok = UIAlertAction(title: "OK", style: .default) { [self] (action) in
            guard let image = self.canvasView.convertToImage() else { return }
            let items: [Any] = [image]
            let activityController = UIActivityViewController (activityItems: items, applicationActivities: nil)
            present(activityController, animated: true)
        }
        alertController.addAction(dontAllow)
        alertController.addAction(ok)
        self.present(alertController, animated: true)
    }
}

extension UIView {
    func convertToImage() -> UIImage? {
        let renderer = UIGraphicsImageRenderer(bounds: bounds)
        return renderer.image { context in
            layer.render(in: context.cgContext)
        }
    }
}
