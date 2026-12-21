//
//  ViewController.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/17.
//

import UIKit

class ViewController: UIViewController {
    
    let justClass = JustSwiftClass()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        self.view.backgroundColor = .systemBackground
        
        justClass.calc(from: "https://www.baidu.com") {
            print("onSum")
        } onDiv: {
            print("onDiv")
        }

    }
    
    override func viewDidAppear(_ animated: Bool) {
        print(justClass.res("黄志飞今年是：", 36, "岁"))
        print(justClass.res_a("黄志飞明年是：", 37, "岁"))
    }

}

