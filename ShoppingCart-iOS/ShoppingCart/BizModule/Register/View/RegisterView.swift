//
//  RegisterView.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/30.
//

import SnapKit
import UIKit

protocol RegisterViewInterfaceProtocol: AnyObject {
    func registerViewSignInTapped()
    func registerViewSignUpTapped()
    func passwordShortError()
    func registerViewAgreementLabelTapped()
}

class RegisterView: UIView {
    lazy var titleLabel = UILabel()
    lazy var usernameTextField = UITextField()
    lazy var emailTextField = UITextField()
    lazy var passwordTextField = UITextField()
    lazy var againPasswordTextField = UITextField()
    lazy var signUpButton = UIButton()
    lazy var signUpLabel = UILabel()
    lazy var signInLabel = UILabel()
    lazy var upView = UIView()
    lazy var middleView = UIView()
    lazy var agreementCheckButton = UIButton()
    lazy var agreementLabel = UILabel()
    lazy var securityButton = UIButton()
    lazy var securityAgainButton = UIButton()

    var securityPassword = false
    var securityPasswordAgain = false
    var checkButton: Bool? = false
    weak var interface: RegisterViewInterfaceProtocol?

    override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
        addView()
        addTarget()
        layoutUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension RegisterView: GeneralViewProtocol {
    func addTarget() {}

    func setupUI() {}

    func layoutUI() {}

    func addView() {}
}

// MARK: UI Action

extension RegisterView {
    func signInTapped() {
        interface?.registerViewSignInTapped()
    }
    
    func signUpTapped() {
        if usernameTextField.text == "" {
            
        }
    }
}

// MARK: Constraints

extension RegisterView {
    func upViewConstraints() {
        self.upView.snp.makeConstraints { make in
            make.top.equalTo(self.snp.top).offset(0)
            make.leading.trailing.equalTo(self).offset(0)
            make.height.equalTo(ScreenSize.height / 2)
        }
    }

    func middleViewConstraints() {
        self.middleView.snp.makeConstraints { make in
            make.top.equalTo(self.snp.top).offset(80)
            make.leading.equalTo(self.snp.leading).offset(20)
            make.trailing.equalTo(self.snp.trailing).offset(-20)
            make.height.equalTo(ScreenSize.height - 160)
        }
    }

    func signUpLabelConstraints() {
        self.signUpLabel.snp.makeConstraints { make in
            make.top.equalTo(self.middleView.snp.top).offset(20)
            make.leading.trailing.equalTo(self).offset(0)
            make.height.equalTo(60)
        }
    }

    func usernameTextFiledConstraints() {
        self.usernameTextField.snp.makeConstraints { make in
            make.top.equalTo(self.signUpLabel.snp.bottom).offset(20)
            make.leading.equalTo(self.snp.leading).offset(25)
            make.trailing.equalTo(self.snp.trailing).offset(-25)
            make.height.equalTo(45)
        }
    }

    func emailTextFiledConstraints() {
        self.emailTextField.snp.makeConstraints { make in
            make.top.equalTo(self.usernameTextField.snp.bottom).offset(15)
            make.leading.trailing.equalTo(self.usernameTextField).offset(0)
            make.height.equalTo(self.usernameTextField).offset(0)
        }
    }

    func passwordTextFiledConstraints() {
        self.passwordTextField.snp.makeConstraints { make in
            make.top.equalTo(self.emailTextField.snp.bottom).offset(15)
            make.leading.trailing.equalTo(self.usernameTextField).offset(0)
            make.height.equalTo(self.usernameTextField).offset(0)
        }
    }

    func againPasswordTextFiledConstraints() {
        self.againPasswordTextField.snp.makeConstraints { make in
            make.top.equalTo(self.passwordTextField.snp.bottom).offset(15)
            make.leading.trailing.equalTo(self.usernameTextField).offset(0)
            make.height.equalTo(self.usernameTextField).offset(0)
        }
    }

    func signUpButtonConstraints() {
        self.signUpButton.snp.makeConstraints { make in
            make.top.equalTo(self.againPasswordTextField.snp.bottom).offset(15)
            make.leading.trailing.equalTo(self.usernameTextField).offset(0)
            make.height.equalTo(self.usernameTextField).offset(0)
        }
    }

    func agremmentCheckButtonConstraints() {
        self.agreementCheckButton.snp.makeConstraints { make in
            make.top.equalTo(self.signUpButton.snp.bottom).offset(5)
            make.leading.equalTo(self.usernameTextField).offset(0)
            make.height.width.equalTo(20)
        }
    }

    func agremmentLabelConstraints() {
        self.agreementLabel.snp.makeConstraints { make in
            make.top.equalTo(self.agreementCheckButton.snp.top).offset(-5)
            make.leading.equalTo(self.agreementCheckButton.snp.trailing).offset(7)
            make.height.equalTo(30)
        }
    }

    func signInLabelConstraints() {
        self.signInLabel.snp.makeConstraints { make in
            make.top.equalTo(self.middleView.snp.bottom).offset(-30)
            make.leading.equalTo(self.usernameTextField.snp.leading).offset(0)
            make.trailing.equalTo(self.usernameTextField.snp.trailing).offset(0)
            make.height.equalTo(30)
        }
    }

    func securityButtonConstraints() {
        self.securityButton.snp.makeConstraints { make in
            make.top.equalTo(self.passwordTextField.snp.top).offset(2)
            make.trailing.equalTo(self.passwordTextField.snp.trailing).offset(-10)
            make.height.width.equalTo(40)
        }
    }

    func securityAgainButtonConstraints() {
        self.securityAgainButton.snp.makeConstraints { make in
            make.top.equalTo(self.againPasswordTextField.snp.top).offset(2)
            make.trailing.equalTo(self.againPasswordTextField.snp.trailing).offset(-10)
            make.height.width.equalTo(40)
        }
    }
}
