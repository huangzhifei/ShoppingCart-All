//
//  UserViewModel.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/29.
//

import Foundation

protocol UsersViewModelProtocol: AnyObject {
    func didError(_ error: Error)
    func didSignUpSuccessful()
    func didSignInSuccessful()
}

/// 注册流程中非 Firebase 直接返回的错误
enum UserViewModelError: LocalizedError {
    /// createUser 成功，但回调里拿不到用户对象
    case missingUserInfo
    /// 用户对象存在，但没有绑定邮箱
    case missingEmail

    var errorDescription: String? {
        switch self {
        case .missingUserInfo:
            return "注册回调中没有返回用户信息"
        case .missingEmail:
            return "当前用户没有绑定邮箱"
        }
    }
}

final class UserViewModel {
    weak var delegate: UsersViewModelProtocol?

    private let auth: AuthService
    private let userRepository: UserRepository

    /// 默认注入 Firebase 实现，现有调用方 `UserViewModel()` 不需要改
    init(auth: AuthService = FirebaseAuthService(),
         userRepository: UserRepository = FirestoreUserRepository()) {
        self.auth = auth
        self.userRepository = userRepository
    }

    func register(username: String, email: String, password: String) {
        // 1. 创建 Auth 账号
        auth.createUser(email: email, password: password) { [weak self] user, error in
            // 失败分支：把 Firebase Auth 错误翻译成中文描述后透传；未覆盖的错误码保持原文
            if let error {
                self?.delegate?.didError(AuthErrorMapper.userFacingError(from: error))
                return
            }
            // 2. 取 uid / email，取不到时报错，不静默 return
            guard let user else {
                self?.delegate?.didError(UserViewModelError.missingUserInfo)
                return
            }
            guard let userEmail = user.email else {
                self?.delegate?.didError(UserViewModelError.missingEmail)
                return
            }
            let uid = user.uid

            // 3. 提交昵称，成功后继续写用户文档
            self?.auth.updateDisplayName(username) { [weak self] error in
                if let error {
                    self?.delegate?.didError(AuthErrorMapper.userFacingError(from: error))
                    return
                }
                // 4. 写用户文档，注册时的几个列表先落空字典
                let userModel = UserModel(
                    id: uid,
                    username: username,
                    email: userEmail,
                    addressList: [:],
                    cart: [:],
                    favList: [:],
                    recentlyList: [:]
                )
                self?.userRepository.save(userModel, uid: uid) { [weak self] error in
                    if let error {
                        self?.delegate?.didError(error)
                        return
                    }
                    // 5. 全部成功只通知一次
                    self?.delegate?.didSignUpSuccessful()
                }
            }
        }
    }

    func login(email: String, password: String) {
        auth.signIn(email: email, password: password) { [weak self] error in
            if let error {
                self?.delegate?.didError(AuthErrorMapper.userFacingError(from: error))
            } else {
                self?.delegate?.didSignInSuccessful()
            }
        }
    }
}
