//
//  ViewController.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/17.
//

import UIKit

class ViewController: UIViewController {
    
    // 闭包表达式语法两种写法
    let res = {(a: String, b: Int, c:String) -> String in return a + String(b) + c}
    
    let res_a: (String, Int, String) -> String = { a, b, c in a + String(b) + c }
    
    // 尾随闭包：当闭包是函数的最后一个参数时，可以把它写在函数调用的括号外面，这种写法叫尾随闭包。
    func calc( from: String, onSum: () -> Void, onDiv: () -> Void ) {
        if from.hasPrefix("https://") {
            onSum()
        } else {
            onDiv()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        self.view.backgroundColor = .systemBackground
        
        calc(from: "https://www.runoob.com", onSum: {
            print("onSum")
        }, onDiv: {
            print("onDiv")
        })
        
        calc(from: "ddd") {
            print("1")
        } onDiv: {
            print("2")
        }

    }
    
    override func viewDidAppear(_ animated: Bool) {
        print(res("黄志飞今年是：", 36, "岁"))
        print(res_a("黄志飞明年是：", 37, "岁"))
    }

}

