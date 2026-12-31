//
//  AlertView.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/31.
//

import UIKit

class AlertView {
    static func alertMessageShow(title: String,
                                 message: String,
                                 controller: UIViewController)
    {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let ok = UIAlertAction(title: "Ok", style: .default)
        alert.addAction(ok)
        controller.present(alert, animated: true)
    }

    static func showAlerWithTwoCustomAction(controller: UIViewController,
                                            title: String,
                                            message: String,
                                            buttonTitle: String,
                                            secondButtonTitle: String,
                                            completion: (() -> Void)? = nil)
    {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let addAction = UIAlertAction(title: buttonTitle, style: .destructive) { _ in
            if let completion = completion {
                completion()
            }
        }
        let addSecondAction = UIAlertAction(title: secondButtonTitle, style: .default) { _ in
        }
        alert.addAction(addAction)
        alert.addAction(addSecondAction)
        controller.present(alert, animated: true)
    }
}
