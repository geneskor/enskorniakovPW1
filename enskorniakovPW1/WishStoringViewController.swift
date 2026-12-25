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

        static let deleteTitle: String = "Delete"
        static let editTitle: String = "Edit"
        static let shareTitle: String = "Share"

        static let editColor: UIColor = .systemBlue
        static let shareColor: UIColor = .systemGreen

        static let editIcon: String = "pencil"
        static let shareIcon: String = "square.and.arrow.up"
        static let deleteIcon: String = "trash"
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
        table.delegate = self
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

    private func saveWishes() {
        defaults.set(wishArray, forKey: Constants.wishesKey)
    }

    private func editWish(at indexPath: IndexPath) {
        guard wishArray.indices.contains(indexPath.row) else { return }

        let editor = EditWishViewController(wish: wishArray[indexPath.row])

        editor.onSave = { [weak self] wish in
            guard let self,
                  self.wishArray.indices.contains(indexPath.row) else { return }

            self.wishArray[indexPath.row] = wish
            self.saveWishes()
            self.table.reloadData()
        }

        present(editor, animated: true)
    }

    private func deleteWish(at indexPath: IndexPath) -> Bool {
        guard indexPath.section == Constants.writtenWishesSection,
              wishArray.indices.contains(indexPath.row) else { return false }

        wishArray.remove(at: indexPath.row)
        saveWishes()
        table.deleteRows(at: [indexPath], with: .automatic)

        return true
    }

    private func shareWish(at indexPath: IndexPath) {
        guard wishArray.indices.contains(indexPath.row) else { return }

        let controller = UIActivityViewController(
            activityItems: [wishArray[indexPath.row]],
            applicationActivities: nil
        )

        controller.popoverPresentationController?.sourceView = table
        controller.popoverPresentationController?.sourceRect = table.rectForRow(at: indexPath)

        present(controller, animated: true)
    }

    private func makeWishMenu(for cell: WrittenWishCell) -> UIMenu {
        let editAction = UIAction(
            title: Constants.editTitle,
            image: UIImage(systemName: Constants.editIcon)
        ) { [weak self, weak cell] _ in
            guard let self, let cell,
                  let indexPath = self.table.indexPath(for: cell) else { return }

            self.editWish(at: indexPath)
        }

        let shareAction = UIAction(
            title: Constants.shareTitle,
            image: UIImage(systemName: Constants.shareIcon)
        ) { [weak self, weak cell] _ in
            guard let self, let cell,
                  let indexPath = self.table.indexPath(for: cell) else { return }

            self.shareWish(at: indexPath)
        }

        let deleteAction = UIAction(
            title: Constants.deleteTitle,
            image: UIImage(systemName: Constants.deleteIcon),
            attributes: .destructive
        ) { [weak self, weak cell] _ in
            guard let self, let cell,
                  let indexPath = self.table.indexPath(for: cell) else { return }

            _ = self.deleteWish(at: indexPath)
        }

        return UIMenu(children: [editAction, shareAction, deleteAction])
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
                self.saveWishes()
                self.table.reloadData()
            }

            return addWishCell

        case Constants.writtenWishesSection:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: WrittenWishCell.reuseId,
                for: indexPath
            )

            guard let wishCell = cell as? WrittenWishCell else { return cell }

            wishCell.configure(
                with: wishArray[indexPath.row],
                menu: makeWishMenu(for: wishCell)
            )

            return wishCell

        default:
            return UITableViewCell()
        }
    }

    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == Constants.writtenWishesSection
    }
}

// MARK: - UITableViewDelegate

extension WishStoringViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        guard indexPath.section == Constants.writtenWishesSection else { return nil }

        let deleteAction = UIContextualAction(
            style: .destructive,
            title: Constants.deleteTitle
        ) { [weak self] _, _, completion in
            completion(self?.deleteWish(at: indexPath) ?? false)
        }

        let editAction = UIContextualAction(
            style: .normal,
            title: Constants.editTitle
        ) { [weak self] _, _, completion in
            completion(true)
            self?.editWish(at: indexPath)
        }

        editAction.backgroundColor = Constants.editColor

        let shareAction = UIContextualAction(
            style: .normal,
            title: Constants.shareTitle
        ) { [weak self] _, _, completion in
            completion(true)
            self?.shareWish(at: indexPath)
        }

        shareAction.backgroundColor = Constants.shareColor

        let configuration = UISwipeActionsConfiguration(
            actions: [deleteAction, editAction, shareAction]
        )

        configuration.performsFirstActionWithFullSwipe = false

        return configuration
    }
}
