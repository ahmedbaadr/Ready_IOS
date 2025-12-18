//
//  DashedLineView.swift
//  Assignment5
//
//  Created by ahmed badr on 18/12/2025.
//

import UIKit

final class DashedLineView: UIView {

    override func layoutSubviews() {
        super.layoutSubviews()

        layer.sublayers?.forEach { $0.removeFromSuperlayer() }

        let shapeLayer = CAShapeLayer()
        shapeLayer.strokeColor = UIColor.systemOrange.withAlphaComponent(0.9).cgColor
        shapeLayer.lineWidth = 1
        shapeLayer.lineDashPattern = [2, 4]
        shapeLayer.fillColor = nil

        let path = CGMutablePath()
        path.move(to: CGPoint(x: 0, y: bounds.midY))
        path.addLine(to: CGPoint(x: bounds.width, y: bounds.midY))

        shapeLayer.path = path
        layer.addSublayer(shapeLayer)
    }
}
