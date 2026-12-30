//
//  AuthErrorMapper.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/30.
//

import FirebaseAuth
import Foundation

/// 把 Firebase Auth 抛出的错误翻译成面向用户的错误
enum AuthErrorMapper {
    /// 已覆盖错误码的中文提示，未覆盖的返回 nil（调用方回落到原始错误）
    private static func chineseMessage(for code: AuthErrorCode) -> String? {
        switch code {
        case .emailAlreadyInUse:
            return "该邮箱已被注册，请直接登录或更换邮箱"
        case .weakPassword:
            return "密码强度过低，请设置至少 6 位字符"
        case .wrongPassword:
            return "密码不正确，请重新输入"
        case .userNotFound:
            return "账号不存在，请确认邮箱是否正确"
        case .invalidEmail:
            return "邮箱格式不正确"
        case .networkError:
            return "网络连接失败，请检查网络后重试"
        case .tooManyRequests:
            return "操作过于频繁，请稍后再试"
        case .userDisabled:
            return "该账号已被禁用，请联系客服"
        case .operationNotAllowed:
            return "该登录方式暂未开启，请联系客服"
        default:
            return nil
        }
    }

    /// 返回带中文描述的错误；非 Auth 错误或未覆盖的错误码原样返回，不吞掉原始信息
    static func userFacingError(from error: Error) -> Error {
        let nsError = error as NSError
        // Firebase Auth 的错误 domain 固定为 AuthErrorDomain，code 即 AuthErrorCode 的 rawValue
        guard nsError.domain == AuthErrorDomain,
              let code = AuthErrorCode(rawValue: nsError.code),
              let message = chineseMessage(for: code) else {
            return error
        }
        return AuthLocalizedError(message: message, underlying: error)
    }
}

/// 带中文描述的错误，中文提示后附上 Firebase 原文，并保留 underlying error 便于排查
struct AuthLocalizedError: LocalizedError {
    /// 中文提示
    let message: String
    /// Firebase 返回的原始错误
    let underlying: Error

    var errorDescription: String? {
        "\(message)（\(underlying.localizedDescription)）"
    }

    var failureReason: String? {
        underlying.localizedDescription
    }
}
