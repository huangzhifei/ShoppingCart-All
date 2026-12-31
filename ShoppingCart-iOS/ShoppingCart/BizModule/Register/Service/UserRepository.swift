//
//  UserRepository.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/31.
//

import FirebaseFirestore
import Foundation

/// 用户文档读写抽象：ViewModel 不再直接持有 Firestore 引用
protocol UserRepository: AnyObject {
    /// 写入用户文档；沿用改动前的行为，setData 不带 merge，整份覆盖
    func save(_ user: UserModel, uid: String, completion: @escaping (Error?) -> Void)

    /// 按 Auth uid 读取用户文档
    func fetch(uid: String,
               completion: @escaping (Result<UserModel, Error>) -> Void)
}

/// 基于 Firestore 的默认实现，集合沿用 COLLECTION_USERS（Users，文档 ID 为 Auth uid）
final class FirestoreUserRepository: UserRepository {
    enum RepositoryError: LocalizedError {
        case documentNotFound(uid: String)

        var errorDescription: String? {
            switch self {
            case .documentNotFound(let uid):
                return "找不到用户数据（uid: \(uid)）"
            }
        }
    }

    private let users: CollectionReference

    init(users: CollectionReference = COLLECTION_USERS) {
        self.users = users
    }

    func save(_ user: UserModel, uid: String, completion: @escaping (Error?) -> Void) {
        // 先用 Firestore.Encoder 编码；编码失败直接回传，不吞掉
        let data: [String: Any]
        do {
            data = try Firestore.Encoder().encode(user)
        } catch {
            completion(error)
            return
        }
        users.document(uid).setData(data) { error in
            completion(error)
        }
    }

    func fetch(uid: String, completion: @escaping (Result<UserModel, Error>) -> Void) {
        users.document(uid).getDocument { snapshot, error in
            if let error {
                completion(.failure(error))
                return
            }
            guard let snapshot, snapshot.exists else {
                completion(.failure(RepositoryError.documentNotFound(uid: uid)))
                return
            }
            do {
                completion(.success(try snapshot.data(as: UserModel.self)))
            } catch {
                completion(.failure(error))
            }
        }
    }
}
