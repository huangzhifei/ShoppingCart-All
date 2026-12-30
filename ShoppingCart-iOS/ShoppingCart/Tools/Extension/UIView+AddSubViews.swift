//
//  UIView+AddSubViews.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/28.
//

import UIKit

extension UIView {
    func addSubViews(_ views: UIView...) {
        for subObject in views {
            addSubview(subObject)
        }
    }

    func addSubViews(_ views: [UIView]) {
        views.forEach { addSubview($0) }
    }
}

extension UIView {
    func roundCornersView(corners: UIRectCorner, radius: CGFloat) {
        let path = UIBezierPath(roundedRect: bounds, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        let mask = CAShapeLayer()
        mask.path = path.cgPath
        layer.mask = mask
    }
}
