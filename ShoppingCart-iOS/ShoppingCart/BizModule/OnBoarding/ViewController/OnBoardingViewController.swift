//
//  OnBoardingViewController.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/28.
//

import UIKit

class OnBoardingViewController: UIViewController, OnBoardingViewInterface {
    func onboardingViewSkipButtonTapped() {
//        let registerVC
//        navigationController?.pushViewController(registerVC, animated: true)
    }

    let onBoardingView = OnBoardingView()

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        view = onBoardingView
        onBoardingView.interface = self
        setupDelegates()
        navigationController?.navigationBar.isHidden = true
    }

    func setupDelegates() {
        onBoardingView.slidesCollectionView.delegate = self
        onBoardingView.slidesCollectionView.dataSource = self
        onBoardingView.slidesCollectionView.register(OnBoardingCollectionViewCell.self, forCellWithReuseIdentifier: OnBoardingCollectionViewCell.identifier)
    }

    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        let screenWidth = scrollView.frame.width
        onBoardingView.currentIndex = Int((scrollView.contentOffset.x / screenWidth) + 0.1)
    }
}

extension OnBoardingViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    /// cell
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = onBoardingView.slidesCollectionView.dequeueReusableCell(withReuseIdentifier: OnBoardingCollectionViewCell.identifier, for: indexPath) as? OnBoardingCollectionViewCell else { return UICollectionViewCell() }
        cell.configure(data: onBoardingView.slidersModel[indexPath.row])
        return cell
    }

    /// section + num
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return onBoardingView.slidersModel.count
    }

    /// height
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: onBoardingView.slidesCollectionView.frame.width, height: onBoardingView.slidesCollectionView.frame.height)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        0
    }
}
