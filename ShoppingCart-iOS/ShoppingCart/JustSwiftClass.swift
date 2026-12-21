//
//  JustSwiftClass.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/21.
//

import UIKit

class JustSwiftClass: NSObject {

    // 闭包表达式语法两种写法
    let res = {(a: String, b: Int, c:String) -> String in
        print("当前类：\(String(describing: JustSwiftClass.self))")
        return a + String(b) + c
    }
    
    let res_a: (String, Int, String) -> String = { a, b, c in
        print("当前类：\(String(describing: JustSwiftClass.self))")
        return a + String(b) + c
    }
    
    // 尾随闭包：当闭包是函数的最后一个参数时，可以把它写在函数调用的括号外面，这种写法叫尾随闭包。
    func calc( from: String, onSum: () -> Void, onDiv: () -> Void ) {
        if from.hasPrefix("https://") {
            onSum()
        } else {
            onDiv()
        }
    }
    
}
