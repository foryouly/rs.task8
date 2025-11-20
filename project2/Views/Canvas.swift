//
//  Canvas.swift
//  project2
//
//  Created by ilya on 17/11/25.
//

import UIKit

class Canvas: UIView {
    
    private var shapeLayers: [CAShapeLayer] = []
    override init(frame: CGRect = .zero) {
        super.init(frame: frame)
        setupAppearance()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupAppearance() {
        layer.shadowOffset = .zero
        layer.shadowRadius = 4.0
        layer.cornerRadius = 8.0
        layer.shadowOpacity = 1.0
        layer.shadowColor = UIColor.customBlack.cgColor
        backgroundColor = .white
    }
    
     func createShapeLayer(path: CGPath, color: UIColor) -> CAShapeLayer {
           let shapeLayer = CAShapeLayer()
           shapeLayer.path = path
           shapeLayer.strokeColor = color.cgColor
           shapeLayer.fillColor = UIColor.clear.cgColor
           shapeLayer.lineWidth = 2.0
           shapeLayer.lineCap = .round
           shapeLayer.lineJoin = .round
           return shapeLayer
       }
    
    func draw(template: DrawingTemplate, colors: [UIColor], duration: TimeInterval) {
        clearCanvas()
        for (index, path) in template.paths.enumerated() {
            let color = colors.count > index ? colors[index]: .black
            let layer = createShapeLayer(path: path, color: color)
            setupAnimation(layer: layer, duration: duration)
            self.layer.addSublayer(layer)
            shapeLayers.append(layer)
        }
    }

    private func setupAnimation(layer: CAShapeLayer, duration: TimeInterval) {
        let animation = CABasicAnimation(keyPath: "strokeEnd")
        animation.fromValue = 0.0
        animation.toValue = 1.0
        animation.duration = duration
        layer.strokeEnd = 1.0
        layer.add(animation, forKey: "pathAnimation")
    }
    
    func clearCanvas() {
        if let sublayers = layer.sublayers  {
            for case let shapelayer as CAShapeLayer in sublayers {
                shapelayer.removeFromSuperlayer()
            }
        }
        shapeLayers.removeAll()
    }
    
}
