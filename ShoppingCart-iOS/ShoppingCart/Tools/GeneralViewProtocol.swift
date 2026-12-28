//
//  GeneralViewProtocol.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/28.
//

import Foundation
import UIKit

@objc protocol GeneralViewProtocol: AnyObject {
    func addView()
    func addTarget()
    func setupUI()
    func layoutUI()
    @objc optional func setupUICustom(title: String, subTitle: String, buttonText: String, image:UIImage)
}
