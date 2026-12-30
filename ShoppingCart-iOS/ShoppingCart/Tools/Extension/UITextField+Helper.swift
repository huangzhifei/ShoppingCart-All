//
//  UITextField+Helper.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/30.
//

import UIKit

extension UITextField {
    func createTextField(title: String? = nil,
                         backgroundColor: UIColor? = nil,
                         textColor: UIColor? = nil,
                         font: UIFont? = nil,
                         placeHolder: String? = nil,
                         cornerRadius: CGFloat? = nil,
                         zPosition: CGFloat? = nil,
                         textAlignment: NSTextAlignment? = .left,
                         isSecureTextEntry: Bool? = nil,
                         borderWidth: CGFloat? = nil,
                         borderColor: CGColor? = nil,
                         attributedPlaceholder: String? = nil,
                         image: UIImage? = nil,
                         secureTextEntry: Bool? = nil)
    {
        self.backgroundColor = backgroundColor
        self.text = title
        self.textColor = textColor
        self.layer.cornerRadius = cornerRadius ?? 0
        self.layer.zPosition = zPosition ?? 1
        self.font = font
        self.layer.borderWidth = borderWidth ?? 0.1
        self.layer.borderColor = borderColor
        self.textAlignment = textAlignment ?? .left
        self.autocapitalizationType = .none
        self.leftViewMode = .always
        self.placeholder = placeHolder
        self.translatesAutoresizingMaskIntoConstraints = true
        self.isSecureTextEntry = secureTextEntry ?? false
        self.attributedPlaceholder = NSAttributedString(string: placeHolder ?? "", attributes: [NSAttributedString.Key.foregroundColor: UIColor.systemGray])

        let imageView = UIImageView(image: image)
        imageView.tintColor = .systemGray
        self.leftView = imageView
        if let isSecureTextEntry {
            self.isSecureTextEntry = isSecureTextEntry
        }
    }
}


extension UITextField {
    func makeError() {
        self.layer.borderColor = UIColor.red.cgColor
        self.layer.borderWidth = 1
    }
    
    func removeError() {
        self.layer.borderColor = UIColor.green.cgColor
        self.layer.borderWidth = 1
    }
}

extension UITextField {
    func padding() {
        self.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: self.frame.width))
        self.leftViewMode = .always
    }
}

extension UITextField {
    func makeDropDownForAddress() {
        self.leftViewMode = .always
        let iconView = UIImageView(frame: CGRect(x: 16, y: 16, width: 16, height: 16))
        iconView.image = UIImage(named: "dropDown")
        let iconContainerView: UIView = UIView(frame: CGRect(x: 0, y: 0, width: 48, height: 45))
        iconContainerView.addSubview(iconView)
        self.rightView = iconContainerView
        self.rightView?.isUserInteractionEnabled = false
        self.tintColor = .lightGray
    }
}
