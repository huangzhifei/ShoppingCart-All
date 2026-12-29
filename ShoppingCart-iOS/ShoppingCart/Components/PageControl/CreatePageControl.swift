//
//  CreatePageControl.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/29.
//

import UIKit

extension UIPageControl {
    func createPageControl(pageIndicatorTintColor: UIColor? = nil,
                           currentPageIndicatorTintColor: UIColor? = nil,
                           contentMode: UIView.ContentMode? = nil,
                           backgroundColor: UIColor? = nil)
    {
        self.pageIndicatorTintColor = pageIndicatorTintColor
        self.currentPageIndicatorTintColor = currentPageIndicatorTintColor
        // 传 nil 时保留系统默认的 contentMode
        if let contentMode {
            self.contentMode = contentMode
        }
        // 传 nil 时保留系统默认的 backgroundColor
        if let backgroundColor {
            self.backgroundColor = backgroundColor
        }
    }
}
