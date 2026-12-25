import UIKit

final class WishStoringViewController: UIViewController {
    private enum Constants {
        static let tableCornerRadius: CGFloat = 20
        static let tableOffset: CGFloat = 20
    }

    private let table: UITableView = UITableView(frame: .zero)
    private var wishArray: [String] = ["I wish to center this wish"]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .blue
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
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return wishArray.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: WrittenWishCell.reuseId,
            for: indexPath
        )

        guard let wishCell = cell as? WrittenWishCell else { return cell }

        wishCell.configure(with: wishArray[indexPath.row])

        return wishCell
    }
}
