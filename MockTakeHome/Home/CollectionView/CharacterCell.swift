//
//  CharacterCell.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 15/02/2026.
//

import UIKit

final class CharacterCell: UICollectionViewCell {
    
    static let reuseIdentifier = "CharacterCell"

    private lazy var stackView = makeStackView()
    private lazy var titleLabel = makeTitle()
    private lazy var chevron = makeChevron()

    override init(frame: CGRect) {
        super.init(frame: frame)

        buildUI()
    }

    func configure(with character: Character) {
        titleLabel.text = character.name
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private extension CharacterCell {
    func buildUI() {
        prepareSubviewsForAutolayout(stackView)
        stackView.constrainToSuperview(padding: .init(top: 5, left: 32, bottom: 5, right: 32))
    }

    func makeStackView() -> UIStackView {
        let stackView = UIStackView(arrangedSubviews: [titleLabel, chevron])
        stackView.axis = .horizontal
        stackView.spacing = 16
        return stackView
    }

    func makeTitle() -> UILabel {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .subheadline)
        label.textColor = .white
        return label
    }

    func makeChevron() -> UIImageView {
        let image = UIImage(systemName: "chevron.right")
        let imageView = UIImageView(image: image)
        imageView.tintColor = .white
        imageView.contentMode = .scaleAspectFit
        return imageView
    }
}
