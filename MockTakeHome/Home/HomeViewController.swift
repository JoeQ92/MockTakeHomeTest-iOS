//
//  HomeViewController.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import UIKit

final class HomeViewController: UIViewController {

    private let viewModel: HomeViewModelType
    private lazy var container = UIView()
    private lazy var dataSource = makeDataSource()
    private lazy var collectionView = makeCollectionView()

    init(viewModel: HomeViewModelType) {
        self.viewModel = viewModel

        super.init(nibName: nil, bundle: nil)

        buildUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        Task {
            await viewModel.fetchAllCharacters()
        }
    }

    /// updateProperties() method automatically tracks Observable properties (see viewModel) and updates views when they change.
    override func updateProperties() {
        super.updateProperties()

        updateSnapshot(with: viewModel.characters)
    }
}

private extension HomeViewController {
    func buildUI() {
        self.title = "Rick and Morty Explorer"

        view.prepareSubviewsForAutolayout(container)
        container.constrainToSuperview()

        container.prepareSubviewsForAutolayout(collectionView)
        collectionView.constrainToSuperview()
    }

    func makeCollectionView() -> UICollectionView {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: makeCollectionViewLayout())
        collectionView.backgroundColor = .clear
        collectionView.register(CharacterCell.self, forCellWithReuseIdentifier: CharacterCell.reuseIdentifier)
        collectionView.register(SectionHeaderView.self,
                                forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
                                withReuseIdentifier: SectionHeaderView.reuseIdentifier)
        collectionView.delegate = self
        return collectionView
    }

    func makeCollectionViewLayout() -> UICollectionViewLayout {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .estimated(44))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)

        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .estimated(44))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])

        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = 4

        let headerSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .estimated(44))
        let header = NSCollectionLayoutBoundarySupplementaryItem(layoutSize: headerSize,
                                                                 elementKind: UICollectionView.elementKindSectionHeader,
                                                                 alignment: .top)
        section.boundarySupplementaryItems = [header]


        return UICollectionViewCompositionalLayout(section: section)
    }

    func makeDataSource() -> DiffableDataSource {
        let dataSource = DiffableDataSource(collectionView: collectionView) { collectionView, indexPath, itemIdentifier in
            switch itemIdentifier {
            case .character(let character):
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CharacterCell.reuseIdentifier, for: indexPath) as? CharacterCell
                cell?.configure(with: character)
                return cell
            }
        }
        dataSource.supplementaryViewProvider = { collectionView, kind, indexPath in
            guard kind == UICollectionView.elementKindSectionHeader else {
                return nil
            }
            let header = collectionView.dequeueReusableSupplementaryView(ofKind: kind,
                                                                         withReuseIdentifier: SectionHeaderView.reuseIdentifier,
                                                                         for: indexPath) as? SectionHeaderView
            let sectionType = self.dataSource.snapshot().sectionIdentifiers[indexPath.section]
            header?.configure(with: sectionType.title)
            return header
        }

        return dataSource
    }

    func updateSnapshot(with characters: [Character]) {
        var snapshot = NSDiffableDataSourceSnapshot<Section, Item>()
        snapshot.appendSections([.characters])

        let items = characters.map { Item.character($0) }
        snapshot.appendItems(items, toSection: .characters)

        dataSource.apply(snapshot, animatingDifferences: true)
    }
}

extension HomeViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        //TODO: Open details screen
    }
}

