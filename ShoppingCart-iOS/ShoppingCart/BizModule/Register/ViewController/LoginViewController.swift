//
//  LoginViewController.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/31.
//

import UIKit

class LoginViewController: UIViewController {
    private let loginView = LoginView()
    private let userViewModel = UserViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.

        view = loginView
        loginView.interface = self
        userViewModel.delegate = self
    }
}

extension LoginViewController: LoginViewInterfaceProtocol {
    func loginViewSignInTapped() {
        guard let email = loginView.emailTextField.text,
              let password = loginView.passwordTextField.text else { return }
        userViewModel.login(email: email, password: password)
    }

    func loginViewSignUpTapped() {
        let signUp = RegisterViewController()
        signUp.modalPresentationStyle = .overFullScreen
        navigationController?.pushViewController(signUp, animated: true)
    }
}

extension LoginViewController: UsersViewModelProtocol {
    func didError(_ error: any Error) {
        AlertView.alertMessageShow(title: "Error", message: error.localizedDescription, controller: self)
    }
    
    func didSignUpSuccessful() {
        
    }

    func didSignInSuccessful() {
//        let tabbar =
    }
}
