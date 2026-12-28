//
//  OnBoardingModelCollectionViewCell.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/28.
//

import UIKit
import SnapKit

final class OnBoardingModelCollectionViewCell: UICollectionViewCell {
    
    // 实例谜题，类共享，使用 static let 就是赋值后就不变了
    static let identifier = "OnBoardingCell"
    
    lazy var onboardingImage = UIImageView()
    lazy var slideTitleLbl = UILabel()
    lazy var slideDescLbl = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addView()
        setupUI()
        layoutUI()
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(data: OnBoardingModel) {
        onboardingImage.image = data.image
        slideTitleLbl.text = data.title
        slideDescLbl.text = data.description
    }
    
}

extension OnBoardingModelCollectionViewCell: GeneralViewProtocol {
    func addTarget() {
        
    }
    
    func setupUI() {
        onboardingImage.createCornerImageView(image: UIImage(named: ""),
                                              tintColor: UIColor.orange,
                                              backgroundColor: UIColor.white,
                                              contentMode: .scaleAspectFit,
                                              isUserInteractionEnabled: false
        )
        
        slideTitleLbl.createLabel(text: "",
                                  backgroundColor: .clear,
                                  textColor: .systemGray,
                                  font: UIFont.Bold_24,
                                  numberOfLines: 2,
                                  textAlignment: .center
        )
        
        slideDescLbl.createLabel(text: "",
                                 backgroundColor: .clear,
                                 textColor: .black,
                                 font: .Regular_16,
                                 numberOfLines: 3,
                                 textAlignment: .center)
    }
    
    func layoutUI() {
        onboardingImageConstraint()
        slideTitleLblConstraint()
        slideDescLblConstraint()
    }
    
    func addView() {
        addSubViews(onboardingImage, slideTitleLbl, slideDescLbl)
    }
}

extension OnBoardingModelCollectionViewCell {
    private func onboardingImageConstraint() {
        onboardingImage.snp.makeConstraints { make in
            make.width.equalTo(safeAreaLayoutGuide.snp.width)
            make.top.equalTo(safeAreaLayoutGuide.snp.top)
            make.bottom.equalTo(slideTitleLbl.snp.top)
            make.leading.trailing.equalTo(safeAreaLayoutGuide)
        }
    }
    
    private func slideTitleLblConstraint() {
        slideTitleLbl.snp.makeConstraints { make in
            make.height.equalTo(82)
            make.width.equalTo(safeAreaLayoutGuide.snp.width)
            make.bottom.equalTo(slideDescLbl.snp.top)
            make.leading.trailing.equalTo(safeAreaLayoutGuide)
        }
    }
    
    private func slideDescLblConstraint() {
        slideDescLbl.snp.makeConstraints { make in
            make.height.equalTo(82)
            make.width.equalTo(safeAreaLayoutGuide.snp.width)
            make.bottom.equalTo(safeAreaLayoutGuide.snp.bottom)
            make.leading.trailing.equalTo(safeAreaLayoutGuide)
        }
    }
    
}
