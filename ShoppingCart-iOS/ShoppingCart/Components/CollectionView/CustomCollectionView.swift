//
//  CustomCollectionView.swift
//  ShoppingCart
//
//  Created by Eric Huang on 2026/12/28.
//

import UIKit

class CustomCollectionView: UICollectionView {
    override init(frame: CGRect, collectionViewLayout layout: UICollectionViewLayout) {
        super.init(frame: frame, collectionViewLayout: layout)
        self.layer.zPosition = 1
        translatesAutoresizingMaskIntoConstraints = false
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// 次要构造器：调用方只关心 id 时的便捷入口
    convenience init(backgroundColor: UIColor? = nil, cornerRadius: CGFloat? = nil, showsScrollIndicator: Bool? = nil, paging: Bool? = nil, layout: UICollectionViewFlowLayout, scrollDirection: UICollectionView.ScrollDirection? = nil, estimatedaItemSize: CGSize? = nil, minimumInterItemSpacing: CGFloat? = nil, minimumLineSpacing: CGFloat? = nil) {
        self.init(frame: .zero, collectionViewLayout: layout)
        if let sd = scrollDirection {
            layout.scrollDirection = sd
        }
        if let et = estimatedaItemSize {
            layout.estimatedItemSize = et
        }
        if let mmis = minimumInterItemSpacing {
            layout.minimumInteritemSpacing = mmis
        }
        if let mmls = minimumLineSpacing {
            layout.minimumLineSpacing = mmls
        }
        self.updateViewContent(backgroundColor: backgroundColor, cornerRadius: cornerRadius, showsScrollIndicator: showsScrollIndicator, paging: paging)
    }

    private func updateViewContent(backgroundColor: UIColor? = nil, cornerRadius: CGFloat? = nil, showsScrollIndicator: Bool? = nil, paging: Bool? = nil) {
        if let bg = backgroundColor {
            self.backgroundColor = bg
        }
        if let cr = cornerRadius {
            self.layer.cornerRadius = cr
        }
        if let ss = showsScrollIndicator {
            showsVerticalScrollIndicator = ss
            showsHorizontalScrollIndicator = ss
        }
        if let pg = paging {
            isPagingEnabled = pg
        }
    }
}
