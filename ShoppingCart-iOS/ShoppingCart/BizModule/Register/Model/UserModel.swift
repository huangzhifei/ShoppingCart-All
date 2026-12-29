//
//  UserModel.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/29.
//

import Foundation

struct UserModel: Codable {
    var id: String?
    var username: String?
    var email: String?
    /// 字典，Key -> String，value -> String
    var addressList: [String: String]?
    /// 字典，Key -> String，value -> Int
    var cart: [String: Int]?
    /// 字典，Key -> String，value -> Bool
    var favList: [String: Bool]?
    /// 字典，Key -> String，value -> Bool
    var recentlyList: [String: Bool]?
}
