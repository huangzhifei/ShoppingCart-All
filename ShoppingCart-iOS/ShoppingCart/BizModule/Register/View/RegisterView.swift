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
    /// 表单校验实现：零依赖的 RegisterFormValidator，View 不再持有带 Firebase 依赖的 ViewModel
    var formValidator: RegisterFormValidating = RegisterFormValidator()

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
    func addTarget() {
        signUpButton.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)
        securityButton.addTarget(self, action: #selector(securityButtonTapped), for: .touchUpInside)
        securityAgainButton.addTarget(self, action: #selector(securityAgainButtonTapped), for: .touchUpInside)

        let gestureA = UITapGestureRecognizer(target: self, action: #selector(signInTapped))
        signInLabel.addGestureRecognizer(gestureA)

        agreementCheckButton.addTarget(self, action: #selector(checkButtonTapped), for: .touchUpInside)

        let gestureB = UITapGestureRecognizer(target: self, action: #selector(agreementTapped))
        agreementLabel.addGestureRecognizer(gestureB)

        let viewGesture = UITapGestureRecognizer(target: self, action: #selector(editKeyboard))
        addGestureRecognizer(viewGesture)
    }

    func setupUI() {
        backgroundColor = .white
        upView.createView(backgroundColor: UIColor(patternImage: UIImage(named: "registerBack")!))
        middleView.createView(backgroundColor: .white,
                              cornerRadius: 22,
                              shadowColor: UIColor.gray.cgColor,
                              shadowOffset: CGSize(width: 5, height: 5))

        signUpLabel.createLabel(text: "SignUp",
                                backgroundColor: .clear,
                                textColor: .mainAppColor,
                                font: .Bold_44,
                                textAlignment: .center)

        usernameTextField.createTextField(backgroundColor: .middleViewColor,
                                          placeHolder: " Username",
                                          cornerRadius: 15,
                                          image: UIImage(systemName: "person")!)

        emailTextField.createTextField(backgroundColor: .middleViewColor,
                                       placeHolder: " Email",
                                       cornerRadius: 15,
                                       image: UIImage(systemName: "envelope")!)

        passwordTextField.createTextField(backgroundColor: .middleViewColor,
                                          placeHolder: "Password",
                                          cornerRadius: 15,
                                          image: UIImage(systemName: "lock.circle")!,
                                          secureTextEntry: true)

        againPasswordTextField.createTextField(backgroundColor: .middleViewColor,
                                               placeHolder: "Again Password",
                                               cornerRadius: 15,
                                               image: UIImage(systemName: "lock.circle")!,
                                               secureTextEntry: true)

        signUpButton.createButton(title: "Sign Up",
                                  backgroundColor: .mainAppColor,
                                  titleColor: .black,
                                  font: .Semibold_18,
                                  cornerRadius: 15)

        agreementCheckButton.createButton(title: "",
                                          backgroundColor: .white,
                                          imageName: "unselected")

        agreementLabel.createLabel(text: "I have read the membership agreement, I accept.",
                                   backgroundColor: .clear,
                                   font: .Regular_15,
                                   numberOfLines: 2,
                                   textAlignment: .left)
        let textAgrement = "I have read the membership agreement, I accept."
        agreementLabel.attributedText = textAgrement.underlineAttriStringText(text: "I have read the membership agreement, I accept.",
                                                                              rangeText1: "",
                                                                              rangeText1Font: .Regular_15,
                                                                              rangeText1Color: .black,
                                                                              rangeText2: "membership agreement",
                                                                              rangeText2Font: .Regular_15,
                                                                              rangeText2Color: .mainAppColor)

        signInLabel.createLabel(text: "Already a Member? Sign In",
                                backgroundColor: .clear,
                                font: .Regular_15,
                                textAlignment: .center)
        let text = "Already a Member? Sign In"
        signInLabel.attributedText = text.underlineAttriStringText(text: "Already a Member? Sign In",
                                                                   rangeText1: "Already a Member?",
                                                                   rangeText1Font: .Regular_15,
                                                                   rangeText1Color: .black,
                                                                   rangeText2: "Sign In",
                                                                   rangeText2Font: .Regular_15,
                                                                   rangeText2Color: .mainAppColor)

        securityButton.createButton(titleColor: .systemGray)
        securityButton.setImage(UIImage(systemName: "eye.slash"), for: .normal)

        securityAgainButton.createButton(titleColor: .systemGray)
        securityAgainButton.setImage(UIImage(systemName: "eye.slash"), for: .normal)
    }

    func layoutUI() {
        upViewConstraints()
        middleViewConstraints()
        signUpLabelConstraints()
        usernameTextFiledConstraints()
        emailTextFiledConstraints()
        passwordTextFiledConstraints()
        againPasswordTextFiledConstraints()
        signUpButtonConstraints()
        agremmentLabelConstraints()
        agremmentCheckButtonConstraints()
        signInLabelConstraints()
        securityButtonConstraints()
        securityAgainButtonConstraints()
    }

    func addView() {
        let viewList: [UIView] = [upView,
                                  middleView,
                                  signUpLabel,
                                  usernameTextField,
                                  emailTextField,
                                  passwordTextField,
                                  againPasswordTextField,
                                  signUpButton,
                                  signInLabel,
                                  agreementCheckButton,
                                  agreementLabel]
        addSubViews(viewList)
        passwordTextField.addSubview(securityButton)
        againPasswordTextField.addSubViews(securityAgainButton)
    }
}

// MARK: UI Action

extension RegisterView {
    @objc func signInTapped() {
        interface?.registerViewSignInTapped()
    }

    @objc func signUpTapped() {
        let input = RegisterFormInput(username: usernameTextField.text ?? "",
                                      email: emailTextField.text ?? "",
                                      password: passwordTextField.text ?? "",
                                      againPassword: againPasswordTextField.text ?? "",
                                      agreedToAgreement: checkButton == true)
        // 校验规则在 RegisterFormValidator，View 只负责把结论展示到对应控件
        guard let error = formValidator.validate(input) else {
            interface?.registerViewSignUpTapped()
            return
        }
        show(error)
    }

    /// 按校验结论展示错误
    private func show(_ error: RegisterFormValidationError) {
        // 协议未勾选时沿用原逻辑：只高亮勾选框，不重置输入框边框
        if case .agreementNotAccepted = error {
            agreementCheckButton.emptyCheckButton()
            return
        }
        resetTextFieldStatus()
        switch error {
        case .emptyUsername:
            usernameTextField.makeError()
        case .emptyEmail:
            emailTextField.makeError()
        case .emptyPassword:
            passwordTextField.makeError()
        case .emptyAgainPassword:
            againPasswordTextField.makeError()
        case .passwordTooShort:
            passwordTextField.makeError()
            againPasswordTextField.makeError()
            interface?.passwordShortError()
        case .agreementNotAccepted:
            // 上面已提前返回
            break
        }
    }

    func resetTextFieldStatus() {
        usernameTextField.removeError()
        emailTextField.removeError()
        passwordTextField.removeError()
        againPasswordTextField.removeError()
    }

    @objc func securityButtonTapped() {
        if securityPassword == false {
            securityButton.setImage(UIImage(systemName: "eye"), for: .normal)
            securityPassword = true
            passwordTextField.isSecureTextEntry = false
        } else {
            securityButton.setImage(UIImage(systemName: "eye.slash"), for: .normal)
            securityPassword = false
            passwordTextField.isSecureTextEntry = true
        }
    }

    @objc func securityAgainButtonTapped() {
        if securityPasswordAgain == false {
            securityAgainButton.setImage(UIImage(systemName: "eye"), for: .normal)
            securityPasswordAgain = true
            againPasswordTextField.isSecureTextEntry = false
        } else {
            securityAgainButton.setImage(UIImage(systemName: "eye.slash"), for: .normal)
            securityPasswordAgain = false
            againPasswordTextField.isSecureTextEntry = true
        }
    }

    @objc func checkButtonTapped() {
        if checkButton == false {
            checkButton = true
            agreementCheckButton.setImage(UIImage(named: "selected"), for: .normal)
        } else {
            checkButton = false
            agreementCheckButton.setImage(UIImage(named: "unselected"), for: .normal)
        }
    }

    @objc func agreementTapped() {
        interface?.registerViewAgreementLabelTapped()
    }

    @objc func editKeyboard() {
        endEditing(true)
    }
}

// MARK: Constraints

extension RegisterView {
    func upViewConstraints() {
        upView.snp.makeConstraints { make in
            make.top.equalTo(self.snp.top).offset(0)
            make.leading.trailing.equalTo(self).offset(0)
            // 半屏背景按父视图高度取比例，横屏时随父视图收缩，不再以外屏高度为基准而溢出
            make.height.equalTo(self.snp.height).multipliedBy(0.5)
        }
    }

    func middleViewConstraints() {
        middleView.snp.makeConstraints { make in
            // 宽度跟随父视图（iPhone 竖屏仍是左右各 20），iPad 上限制最大宽度后居中
            make.centerX.equalTo(self)
            make.width.equalTo(self).offset(-40).priority(.high)
            make.width.lessThanOrEqualTo(520)
            // 上下贴安全区：优先保留 20 / 30 的边距，可用高度不足时由最小边距与内部最小间距让位
            make.top.equalTo(self.safeAreaLayoutGuide.snp.top).offset(20).priority(.high)
            make.top.greaterThanOrEqualTo(self.safeAreaLayoutGuide.snp.top).offset(8)
            make.bottom.equalTo(self.safeAreaLayoutGuide.snp.bottom).offset(-30).priority(.high)
            make.bottom.lessThanOrEqualTo(self.safeAreaLayoutGuide.snp.bottom).offset(-8)
        }
    }

    func signUpLabelConstraints() {
        signUpLabel.snp.makeConstraints { make in
            make.top.equalTo(self.middleView.snp.top).offset(20).priority(.high)
            make.top.greaterThanOrEqualTo(self.middleView.snp.top).offset(8)
            make.leading.trailing.equalTo(self.middleView).offset(0)
            // 标题高度优先 60，空间紧张时最低压到 52（44 号字仍不会被裁切）
            make.height.equalTo(60).priority(.high)
            make.height.greaterThanOrEqualTo(52)
        }
    }

    func usernameTextFiledConstraints() {
        usernameTextField.snp.makeConstraints { make in
            make.top.equalTo(self.signUpLabel.snp.bottom).offset(20).priority(.high)
            make.top.greaterThanOrEqualTo(self.signUpLabel.snp.bottom).offset(6)
            // 输入框改为相对卡片内缩 5（等价于改动前距视图边缘 25），iPad 上卡片限宽后不会溢出卡片
            make.leading.equalTo(self.middleView.snp.leading).offset(5)
            make.trailing.equalTo(self.middleView.snp.trailing).offset(-5)
            // 高度优先 45，空间紧张时最低压到 30，其余输入框跟随这个高度
            make.height.equalTo(45).priority(.high)
            make.height.greaterThanOrEqualTo(30)
        }
    }

    func emailTextFiledConstraints() {
        emailTextField.snp.makeConstraints { make in
            make.top.equalTo(self.usernameTextField.snp.bottom).offset(15).priority(.high)
            make.top.greaterThanOrEqualTo(self.usernameTextField.snp.bottom).offset(6)
            make.leading.trailing.equalTo(self.usernameTextField).offset(0)
            make.height.equalTo(self.usernameTextField).offset(0)
        }
    }

    func passwordTextFiledConstraints() {
        passwordTextField.snp.makeConstraints { make in
            make.top.equalTo(self.emailTextField.snp.bottom).offset(15).priority(.high)
            make.top.greaterThanOrEqualTo(self.emailTextField.snp.bottom).offset(6)
            make.leading.trailing.equalTo(self.usernameTextField).offset(0)
            make.height.equalTo(self.usernameTextField).offset(0)
        }
    }

    func againPasswordTextFiledConstraints() {
        againPasswordTextField.snp.makeConstraints { make in
            make.top.equalTo(self.passwordTextField.snp.bottom).offset(15).priority(.high)
            make.top.greaterThanOrEqualTo(self.passwordTextField.snp.bottom).offset(6)
            make.leading.trailing.equalTo(self.usernameTextField).offset(0)
            make.height.equalTo(self.usernameTextField).offset(0)
        }
    }

    func signUpButtonConstraints() {
        signUpButton.snp.makeConstraints { make in
            make.top.equalTo(self.againPasswordTextField.snp.bottom).offset(15).priority(.high)
            make.top.greaterThanOrEqualTo(self.againPasswordTextField.snp.bottom).offset(6)
            make.leading.trailing.equalTo(self.usernameTextField).offset(0)
            make.height.equalTo(self.usernameTextField).offset(0)
        }
    }

    func agremmentCheckButtonConstraints() {
        agreementCheckButton.snp.makeConstraints { make in
            make.top.equalTo(self.signUpButton.snp.bottom).offset(5).priority(.high)
            make.top.greaterThanOrEqualTo(self.signUpButton.snp.bottom).offset(4)
            make.leading.equalTo(self.usernameTextField).offset(0)
            make.height.width.equalTo(20)
        }
    }

    func agremmentLabelConstraints() {
        agreementLabel.snp.makeConstraints { make in
            make.top.equalTo(self.agreementCheckButton.snp.top).offset(-5)
            make.leading.equalTo(self.agreementCheckButton.snp.trailing).offset(7)
            make.height.equalTo(30)
        }
    }

    func signInLabelConstraints() {
        signInLabel.snp.makeConstraints { make in
            // 底部文案固定在卡片底部，并被上面的协议行从下方顶住：
            // 空间够时保持原位置，空间不足时先压缩上面的间距，不会压到协议行上
            make.top.equalTo(self.middleView.snp.bottom).offset(-30)
            make.top.greaterThanOrEqualTo(self.agreementLabel.snp.bottom).offset(6)
            make.leading.equalTo(self.usernameTextField.snp.leading).offset(0)
            make.trailing.equalTo(self.usernameTextField.snp.trailing).offset(0)
            make.height.equalTo(30)
        }
    }

    func securityButtonConstraints() {
        securityButton.snp.makeConstraints { make in
            make.top.equalTo(self.passwordTextField.snp.top).offset(2)
            make.trailing.equalTo(self.passwordTextField.snp.trailing).offset(-10)
            make.height.width.equalTo(40)
        }
    }

    func securityAgainButtonConstraints() {
        securityAgainButton.snp.makeConstraints { make in
            make.top.equalTo(self.againPasswordTextField.snp.top).offset(2)
            make.trailing.equalTo(self.againPasswordTextField.snp.trailing).offset(-10)
            make.height.width.equalTo(40)
        }
    }
}
