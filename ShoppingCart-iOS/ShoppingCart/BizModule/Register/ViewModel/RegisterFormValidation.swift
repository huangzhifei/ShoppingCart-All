//
//  RegisterFormValidation.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/31.
//

import Foundation

/// 注册表单的原始输入：由 View 收集，交给 ViewModel 层校验
struct RegisterFormInput {
    var username: String
    var email: String
    var password: String
    var againPassword: String
    var agreedToAgreement: Bool
}

/// 注册表单校验结果：每个 case 对应 View 上一处需要提示的控件
enum RegisterFormValidationError: Error {
    case emptyUsername
    case emptyEmail
    case emptyPassword
    case emptyAgainPassword
    case passwordTooShort(minimumLength: Int)
    case agreementNotAccepted
}

/// 注册表单校验能力：View / ViewModel 只依赖这个协议把结论落到 UI 上
protocol RegisterFormValidating {
    /// 返回第一条未通过的规则；全部通过返回 nil
    func validate(_ input: RegisterFormInput) -> RegisterFormValidationError?
}

/// 零依赖的表单校验实现：只放规则，不引用 Firebase、UIKit，也不持有 ViewModel
struct RegisterFormValidator: RegisterFormValidating {
    /// 密码最小长度，沿用改动前硬编码的 6
    let minimumPasswordLength: Int

    init(minimumPasswordLength: Int = 6) {
        self.minimumPasswordLength = minimumPasswordLength
    }

    /// 顺序与改动前 `RegisterView.signUpTapped` 的 if/else 链一致：命中第一条即返回
    func validate(_ input: RegisterFormInput) -> RegisterFormValidationError? {
        if input.username.isEmpty {
            return .emptyUsername
        }
        if input.email.isEmpty {
            return .emptyEmail
        }
        if input.password.isEmpty {
            return .emptyPassword
        }
        if input.againPassword.isEmpty {
            return .emptyAgainPassword
        }
        if input.password.count < minimumPasswordLength {
            return .passwordTooShort(minimumLength: minimumPasswordLength)
        }
        if !input.agreedToAgreement {
            return .agreementNotAccepted
        }
        return nil
    }
}
