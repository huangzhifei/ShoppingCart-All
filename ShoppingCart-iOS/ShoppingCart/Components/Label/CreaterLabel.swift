//
//  CreaterLabel.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/28.
//

import UIKit

extension UILabel {
    func createLabel(text: String? = nil,
                     backgroundColor: UIColor? = nil,
                     textColor: UIColor? = nil,
                     font: UIFont? = nil,
                     cornerRadius: CGFloat? = nil,
                     zPosition: CGFloat? = nil,
                     numberOfLines: Int? = nil,
                     textAlignment: NSTextAlignment? = .left) {
        self.backgroundColor = backgroundColor ?? .clear
        self.font = font
        self.text = text
        self.textColor = textColor
        self.layer.cornerRadius = cornerRadius ?? 0
        self.layer.masksToBounds = true
        self.layer.zPosition = zPosition ?? 0
        self.numberOfLines = numberOfLines ?? 1
        self.textAlignment = textAlignment ?? .left
        self.isUserInteractionEnabled = true
    }
}
