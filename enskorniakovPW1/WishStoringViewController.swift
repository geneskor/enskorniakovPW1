import UIKit

final class WishStoringViewController: UIViewController {
    private enum Constants {
        static let tableCornerRadius: CGFloat = 20
        static let tableOffset: CGFloat = 20

        static let numberOfSections: Int = 2
        static let addWishSection: Int = 0
        static let writtenWishesSection: Int = 1
        static let addWishRows: Int = 1

        static let wishesKey: String = "wishes"
    }

    private let table: UITableView = UITableView(frame: .zero)
    private let defaults = UserDefaults.standard
    private var wishArray: [String] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .blue

        wishArray = defaults.array(forKey: Constants.wishesKey) as? [String] ?? []

        configureTable()
    }

    private func configureTable() {
        view.addSubview(table)
        table.translatesAutoresizingMaskIntoConstraints = false
        table.backgroundColor = .systemYellow
        table.separatorStyle = .singleLine
        table.dataSource = self
        table.layer.cornerRadius = Constants.tableCornerRadius
        table.rowHeight = UITableView.automaticDimension

        table.register(WrittenWishCell.self, forCellReuseIdentifier: WrittenWishCell.reuseId)
        table.register(AddWishCell.self, forCellReuseIdentifier: AddWishCell.reuseId)

        NSLayoutConstraint.activate([
            table.topAnchor.constraint(equalTo: view.topAnchor, constant: Constants.tableOffset),
            table.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -Constants.tableOffset),
            table.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.tableOffset),
            table.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.tableOffset)
        ])
    }
}

// MARK: - UITableViewDataSource

extension WishStoringViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return Constants.numberOfSections
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case Constants.addWishSection:
            return Constants.addWishRows
        case Constants.writtenWishesSection:
            return wishArray.count
        default:
            return 0
        }
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case Constants.addWishSection:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: AddWishCell.reuseId,
                for: indexPath
            )

            guard let addWishCell = cell as? AddWishCell else { return cell }

            addWishCell.addWish = { [weak self] wish in
                guard let self else { return }

                self.wishArray.append(wish)
                self.defaults.set(self.wishArray, forKey: Constants.wishesKey)
                self.table.reloadData()
            }

            return addWishCell

        case Constants.writtenWishesSection:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: WrittenWishCell.reuseId,
                for: indexPath
            )

            guard let wishCell = cell as? WrittenWishCell else { return cell }

            wishCell.configure(with: wishArray[indexPath.row])

            return wishCell

        default:
            return UITableViewCell()
        }
    }
}
