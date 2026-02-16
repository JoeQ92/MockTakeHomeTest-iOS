//
//  HomeViewController.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import UIKit

final class HomeViewController: UIViewController {

    typealias DiffableDataSource = UICollectionViewDiffableDataSource<HomeSection, HomeItem>

    private let viewModel: HomeViewModelType
    private lazy var stackView = makeStackView()
    private lazy var filter = makeFilter()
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
        
        viewModel.fetchEverything()
    }

    /// updateProperties() method automatically tracks Observable properties (see viewModel) and updates views when they change.
    override func updateProperties() {
        super.updateProperties()

        updateSnapshot()
    }
}

private extension HomeViewController {
    func buildUI() {
        self.title = "Rick and Morty Explorer"
        view.backgroundColor = .systemBackground

        view.prepareSubviewsForAutolayout(stackView)
        stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10).isActive = true
        stackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 32).isActive = true
        stackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -32).isActive = true
        stackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: 10).isActive = true
    }

    func makeStackView() -> UIStackView {
        let stackView = UIStackView(arrangedSubviews: [filter, collectionView])
        stackView.axis = .vertical
        stackView.spacing = 20
        return stackView
    }

    func makeFilter() -> UISegmentedControl {
        let filter = UISegmentedControl(items: HomeSection.allCases.map{ $0.title })
        filter.selectedSegmentIndex = viewModel.currentSelection.rawValue
        filter.addAction(filterAction(for: filter), for: .valueChanged)
        return filter
    }

    func filterAction(for control: UISegmentedControl) -> UIAction {
        UIAction { [weak self] _ in
            self?.viewModel.select(section: HomeSection.allCases[control.selectedSegmentIndex])
        }
    }

    func makeCollectionView() -> UICollectionView {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: makeCollectionViewLayout())
        collectionView.backgroundColor = .clear
        collectionView.register(HomeCell.self, forCellWithReuseIdentifier: HomeCell.reuseIdentifier)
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

        return UICollectionViewCompositionalLayout(section: section)
    }

    func makeDataSource() -> DiffableDataSource {
        .init(collectionView: collectionView) { collectionView, indexPath, itemIdentifier in
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: HomeCell.reuseIdentifier, for: indexPath) as? HomeCell

            let item: HomeCellItemType
            switch itemIdentifier {
            case .character(let character): item = character
            case .episode(let episode): item = episode
            case .location(let location): item = location
            }
            cell?.configure(with: item)

            return cell
        }
    }

    func updateSnapshot() {
        var snapshot = NSDiffableDataSourceSnapshot<HomeSection, HomeItem>()

        if !viewModel.characters.isEmpty && viewModel.currentSelection == .characters {
            snapshot.appendSections([.characters])
            snapshot.appendItems(viewModel.characters.map { HomeItem.character($0) }, toSection: .characters)
        }

        if !viewModel.locations.isEmpty && viewModel.currentSelection == .locations {
            snapshot.appendSections([.locations])
            snapshot.appendItems(viewModel.locations.map { HomeItem.location($0) }, toSection: .locations)
        }

        if !viewModel.episodes.isEmpty && viewModel.currentSelection == .episodes {
            snapshot.appendSections([.episodes])
            snapshot.appendItems(viewModel.episodes.map { HomeItem.episode($0) }, toSection: .episodes)
        }

        dataSource.apply(snapshot, animatingDifferences: true)
    }
}

extension HomeViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        //TODO: Open details screen
    }
}

