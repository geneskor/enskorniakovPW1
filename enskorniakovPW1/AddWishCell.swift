import UIKit

final class AddWishCell: UITableViewCell {
    static let reuseId: String = "AddWishCell"

    private enum Constants {
        static let horizontalOffset: CGFloat = 16
        static let verticalOffset: CGFloat = 8
        static let spacing: CGFloat = 8
        static let textViewHeight: CGFloat = 80
        static let textViewHeightPriority: UILayoutPriority = UILayoutPriority(999)
        static let buttonHeight: CGFloat = 44
        static let cornerRadius: CGFloat = 10
        static let buttonText: String = "Add wish"
        static let backgroundColor: UIColor = .systemBackground
        static let buttonTitleColor: UIColor = .systemPink
        static let textFont: UIFont = UIFont.systemFont(ofSize: 16)
    }

    var addWish: ((String) -> ())?

    private let wishTextView: UITextView = UITextView()
    private let addButton: UIButton = UIButton(type: .system)

    // MARK: - Lifecycle

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configureUI() {
        selectionStyle = .none
        backgroundColor = .clear

        contentView.addSubview(wishTextView)
        contentView.addSubview(addButton)

        wishTextView.translatesAutoresizingMaskIntoConstraints = false
        wishTextView.backgroundColor = Constants.backgroundColor
        wishTextView.layer.cornerRadius = Constants.cornerRadius
        wishTextView.font = Constants.textFont

        addButton.translatesAutoresizingMaskIntoConstraints = false
        addButton.backgroundColor = Constants.backgroundColor
        addButton.layer.cornerRadius = Constants.cornerRadius
        addButton.setTitle(Constants.buttonText, for: .normal)
        addButton.setTitleColor(Constants.buttonTitleColor, for: .normal)
        addButton.addTarget(self, action: #selector(addWishPressed), for: .touchUpInside)

        let heightConstraint = wishTextView.heightAnchor.constraint(
            equalToConstant: Constants.textViewHeight
        )

        heightConstraint.priority = Constants.textViewHeightPriority

        NSLayoutConstraint.activate([
            wishTextView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Constants.verticalOffset),
            wishTextView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.horizontalOffset),
            wishTextView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.horizontalOffset),
            heightConstraint,

            addButton.topAnchor.constraint(equalTo: wishTextView.bottomAnchor, constant: Constants.spacing),
            addButton.leadingAnchor.constraint(equalTo: wishTextView.leadingAnchor),
            addButton.trailingAnchor.constraint(equalTo: wishTextView.trailingAnchor),
            addButton.heightAnchor.constraint(equalToConstant: Constants.buttonHeight),
            addButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Constants.verticalOffset)
        ])
    }

    @objc
    private func addWishPressed() {
        let wish = (wishTextView.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)

        guard !wish.isEmpty else { return }

        wishTextView.text = ""
        wishTextView.resignFirstResponder()
        addWish?(wish)
    }
}
