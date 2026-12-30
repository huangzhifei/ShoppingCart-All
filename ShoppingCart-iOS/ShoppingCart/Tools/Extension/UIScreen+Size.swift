//
//  UIScreen+Size.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/30.
//

import UIKit

@MainActor
struct ScreenSize {
    static var width: CGFloat { size.width }
    static var height: CGFloat { size.height }

    // 从当前活跃的 UIWindowScene 取尺寸，代替已废弃的 UIScreen.main
    private static var size: CGSize {
        activeWindowScene?.screen.bounds.size ?? .zero
    }

    private static var activeWindowScene: UIWindowScene? {
        let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
        return scenes.first { $0.activationState == .foregroundActive } ?? scenes.first
    }
}

@MainActor
struct tabBarSize {
    static func tabBarHeightOffset(tabBarMinY: CGFloat) -> Int {
        if ScreenSize.height > 800 {
            return Int(tabBarMinY - 62)
        } else {
            return Int(tabBarMinY - 32)
        }
    }
}
