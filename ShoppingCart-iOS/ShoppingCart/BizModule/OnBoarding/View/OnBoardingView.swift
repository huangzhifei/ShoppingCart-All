//
//  OnBoardingView.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/28.
//

import SnapKit
import UIKit

protocol OnBoardingViewInterface: AnyObject {
    func onboardingViewSkipButtonTapped()
}

class OnBoardingView: UIView {
    lazy var MainView = UIView()
    lazy var skipButton = UIButton()
    lazy var pageControl = UIPageControl()
    lazy var slidesCollectionView = CustomCollectionView(backgroundColor: .white, showsScrollIndicator: false, paging: true, layout: UICollectionViewFlowLayout(), scrollDirection: .horizontal)

    weak var interface: OnBoardingViewInterface?
    var slidersModel: [OnBoardingModel] = []

    override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
        addView()
        addTarget()
        layoutUI()
        setSlides()
        pageControl.numberOfPages = slidersModel.count
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    var currentIndex = 0 {
        didSet {
            pageControl.currentPage = currentIndex
            if currentIndex == slidersModel.count - 1 {
                skipButton.setTitle("注册", for: .normal)
            } else {
                skipButton.setTitle("继续", for: .normal)
            }
        }
    }

    func setSlides() {
        let model_1 = OnBoardingModel(title: "一键访问数千种产品", image: UIImage(named: "main"), description: "你可以在成千上万的类别、颜色、尺码和品牌中找到最适合你的产品。")
        let model_2 = OnBoardingModel(title: "列出你最喜欢的产品", image: UIImage(named: "fav"), description: "你可以通过将适合你的产品添加到收藏夹，在单一页面上查看它们。")
        let model_3 = OnBoardingModel(title: "快速且安全的付款", image: UIImage(named: "payment"), description: "你可以用信用卡、汇票和 EFT 安全付款。")
        slidersModel = [model_1, model_2, model_3]
    }
}

extension OnBoardingView: GeneralViewProtocol {
    func setupUI() {
        backgroundColor = .white
        skipButton.createButton(title: "继续",
                                backgroundColor: .mainAppColor,
                                titleColor: .white,
                                font: .Semibold_18,
                                cornerRadius: 20)
        pageControl.createPageControl(pageIndicatorTintColor: .gray,
                                      currentPageIndicatorTintColor: .orange,
                                      contentMode: .scaleToFill)
    }

    func layoutUI() {
        slidesCollectionConstraints()
        pageControlConstraints()
        skipButtonConstraints()
    }

    func addView() {
        addSubViews(slidesCollectionView, pageControl, skipButton, MainView)
    }

    func addTarget() {
        skipButton.addTarget(self, action: #selector(skipButtonTapped), for: .touchUpInside)
    }
}

extension OnBoardingView {
    @objc func skipButtonTapped() {
        if currentIndex == slidersModel.count - 1 {
            interface?.onboardingViewSkipButtonTapped()
        } else {
            currentIndex += 1
            slidesCollectionView.scrollToItem(at: IndexPath(item: currentIndex, section: 0), at: UICollectionView.ScrollPosition.centeredHorizontally, animated: true)
        }
    }

    func slidesCollectionConstraints() {
        slidesCollectionView.snp.makeConstraints { make in
            make.top.equalTo(self.snp.top).offset(60)
            make.leading.equalTo(self.snp.leading).offset(20)
            make.trailing.equalTo(self.snp.trailing).offset(-20)
            make.height.equalTo(380)
        }
    }

    func pageControlConstraints() {
        pageControl.snp.makeConstraints { make in
            make.top.equalTo(slidesCollectionView.snp.bottom).offset(20)
            make.leading.trailing.equalTo(slidesCollectionView).offset(0)
            make.height.equalTo(15)
        }
    }

    func skipButtonConstraints() {
        skipButton.snp.makeConstraints { make in
            make.top.equalTo(pageControl.snp.bottom).offset(20)
            make.leading.equalTo(slidesCollectionView.snp.leading).offset(0)
            make.trailing.equalTo(slidesCollectionView.snp.trailing).offset(0)
            make.height.equalTo(50)
        }
    }
}
