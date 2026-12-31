//
//  AuthService.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/31.
//

import FirebaseAuth
import Foundation

/// Auth 账号信息：只保留注册流程用到的字段，避免 ViewModel 直接依赖 FirebaseAuth 的 User 类型
struct AuthUser {
    let uid: String
    let email: String?
}

/// Auth 账号能力抽象：注册、登录、修改昵称
/// 回调沿用 Firebase 的「结果 + 错误」形式，方便 ViewModel 保持原有的分支顺序
protocol AuthService: AnyObject {
    /// 创建账号；成功时结果里带 uid / email，失败时错误原样透传
    func createUser(email: String,
                    password: String,
                    completion: @escaping (AuthUser?, Error?) -> Void)

    /// 邮箱密码登录
    func signIn(email: String,
                password: String,
                completion: @escaping (Error?) -> Void)

    /// 修改当前登录用户的昵称（createProfileChangeRequest + commitChanges）
    func updateDisplayName(_ displayName: String, completion: @escaping (Error?) -> Void)
}

/// 基于 FirebaseAuth 的默认实现
final class FirebaseAuthService: AuthService {
    /// 新账号已创建但拿不到当前登录用户时返回（正常注册流程不会出现）
    enum ServiceError: LocalizedError {
        case missingCurrentUser

        var errorDescription: String? {
            switch self {
            case .missingCurrentUser:
                return "当前没有已登录的账号，请重新登录"
            }
        }
    }

    private let auth: Auth

    init(auth: Auth = Auth.auth()) {
        self.auth = auth
    }

    func createUser(email: String,
                    password: String,
                    completion: @escaping (AuthUser?, Error?) -> Void) {
        auth.createUser(withEmail: email, password: password) { authResult, error in
            completion(authResult.map { AuthUser(uid: $0.user.uid, email: $0.user.email) }, error)
        }
    }

    func signIn(email: String, password: String, completion: @escaping (Error?) -> Void) {
        auth.signIn(withEmail: email, password: password) { _, error in
            completion(error)
        }
    }

    func updateDisplayName(_ displayName: String, completion: @escaping (Error?) -> Void) {
        guard let user = auth.currentUser else {
            completion(ServiceError.missingCurrentUser)
            return
        }
        let request = user.createProfileChangeRequest()
        request.displayName = displayName
        request.commitChanges(completion: completion)
    }
}
