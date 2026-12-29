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
                           contentMode: ContentMode?,
                           backgroundColor: UIColor? = nil)
    {
        self.pageIndicatorTintColor = .gray
        self.currentPageIndicatorTintColor = .orange
        self.contentMode = .scaleToFill
    }
}
