//
//  CreateButton.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/28.
//

import UIKit

extension UIButton {
    func createButton(title: String? = nil,
                      backgroundColor: UIColor? = nil,
                      titleColor: UIColor? = nil,
                      font: UIFont? = nil,
                      cornerRadius: CGFloat? = nil,
                      imageName: String? = nil,
                      zPosition: CGFloat? = nil)
    {
        self.backgroundColor = backgroundColor
        self.setTitle(title, for: .normal)
        self.tintColor = titleColor
        self.titleLabel?.textColor = titleColor
        self.layer.cornerRadius = cornerRadius ?? 0
        self.layer.masksToBounds = true
        self.setImage(UIImage(named: imageName ?? ""), for: .normal)
        self.layer.zPosition = zPosition ?? 0
    }
}

extension UIButton {
    func emptyCheckButton() {
        self.layer.borderColor = UIColor.red.cgColor
        self.layer.borderWidth = 1
    }

    func addBorderColor(borderColor: CGColor) {
        self.layer.borderColor = borderColor
        self.layer.borderWidth = 1
    }
}
