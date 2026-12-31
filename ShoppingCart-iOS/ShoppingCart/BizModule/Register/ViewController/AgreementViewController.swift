//
//  AgreementViewController.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/31.
//

import SnapKit
import UIKit

class AgreementViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        view.backgroundColor = .white
        addView()
        setupUI()
        layoutUI()
    }

    var mainScrollView = UIScrollView()
    var agreementTextView = UITextView()
    var upView = UIView()

    var agreementText = """
        会员协议
         最后更新：2023年3月20日

        合同测试 - 合同测试 - 合同测试 - 合同测试 - 合同测试 - 合同测试 - 合同测试 - 协议 协议测试 - 协议测试

        争议解决：在解决因本协议实施或解释而产生的任何争议时，适用土耳其共和国法律;土耳其共和国法院获授权。
    """
}

// MARK: GeneralViewProtocol

extension AgreementViewController: GeneralViewProtocol {
    func addTarget() {}

    func setupUI() {
        upView.createView(backgroundColor: .gray, cornerRadius: 5)
        agreementTextView.text = agreementText
        agreementTextView.font = .Regular_16
        agreementTextView.tintColor = .black
        agreementTextView.translatesAutoresizingMaskIntoConstraints = false
    }

    func layoutUI() {
        agreementTextViewConstraints()
        upViewConstraints()
    }

    func addView() {
        view.addSubview(agreementTextView)
        view.addSubview(upView)
    }
}

// MARK: Constraints

extension AgreementViewController {
    func agreementTextViewConstraints() {
        agreementTextView.snp.makeConstraints { make in
            make.top.equalTo(self.view.snp.top).offset(50)
            make.leading.equalTo(self.view.snp.leading).offset(10)
            make.trailing.equalTo(self.view.snp.trailing).offset(-10)
            // 高度不再取屏幕高度，改为下贴安全区底部，横屏时随可视区收缩
            make.bottom.equalTo(self.view.safeAreaLayoutGuide.snp.bottom).offset(-12)
        }
    }

    func upViewConstraints() {
        upView.snp.makeConstraints { make in
            make.top.equalTo(self.view.snp.top).offset(20)
            make.centerX.equalTo(self.view.snp.centerX)
            make.size.equalTo(CGSize(width: 80, height: 3))
        }
    }
}
