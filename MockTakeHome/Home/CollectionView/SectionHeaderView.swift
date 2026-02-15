//
//  SectionHeaderView.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 15/02/2026.
//

import UIKit

final class SectionHeaderView: UICollectionReusableView {

    static let reuseIdentifier = "SectionHeaderView"

    private lazy var titleLabel = makeTitle()

    override init(frame: CGRect) {
        super.init(frame: frame)

        buildUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with title: String) {
        titleLabel.text = title
    }
}

private extension SectionHeaderView {
    func buildUI() {
        prepareSubviewsForAutolayout(titleLabel)
        titleLabel.constrainToSuperview(padding: .init(top: 5, left: 16, bottom: 5, right: 16))
    }

    func makeTitle() -> UILabel {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .headline)
        label.textColor = .white
        return label
    }
}
