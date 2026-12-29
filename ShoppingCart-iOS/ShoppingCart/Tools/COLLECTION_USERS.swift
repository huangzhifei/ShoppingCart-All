//
//  COLLECTION_USERS.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/29.
//

import Foundation
import FirebaseFirestore

private let database = Firestore.firestore()

let COLLECTION_USERS = database.collection("Users")
