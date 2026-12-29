//
//  UIColor+AppColor.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/29.
//

import UIKit

extension UIColor {
    static var mainAppColor: UIColor {
        UIColor(hexString: "#FC9D03")
    }

    static var cartCountBackGroundColor: UIColor {
        UIColor(hexString: "#FFFBEE")
    }

    static var profileUpViewBackGorundColor: UIColor {
        UIColor(hexString: "#F3B03D")
    }

    static var borderColor: UIColor {
        UIColor(hexString: "#444444")
    }

    static var fastDeliveryColor: UIColor {
        UIColor(hexString: "#279521")
    }

    static var middleViewColor: UIColor {
        UIColor(hexString: "#EEEEEE")
    }

    static var mainBorderColor: UIColor {
        UIColor(hexString: "EBF0F2")
    }

    static var shadowColor: UIColor {
        UIColor(red: 0.253, green: 0.46, blue: 0.81, alpha: 0.08)
    }

    convenience init(hexString: String) {
        let hex = hexString.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int = UInt64()
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(red: CGFloat(r) / 255, green: CGFloat(g) / 255, blue: CGFloat(b) / 255, alpha: CGFloat(a) / 255)
    }
}
