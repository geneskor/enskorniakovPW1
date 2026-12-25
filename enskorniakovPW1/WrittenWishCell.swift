import UIKit

final class WrittenWishCell: UITableViewCell {
    static let reuseId: String = "WrittenWishCell"

    private enum Constants {
        static let wrapColor: UIColor = .systemGray6
        static let wrapRadius: CGFloat = 10
        static let wrapOffsetV: CGFloat = 8
        static let wrapOffsetH: CGFloat = 16
        static let wishLabelOffset: CGFloat = 12
        static let labelHorizontalOffset: CGFloat = 48
        static let wrapHeightPriority: UILayoutPriority = UILayoutPriority(999)

        static let menuButtonSize: CGFloat = 44
        static let menuButtonOffset: CGFloat = 4
        static let menuIcon: String = "ellipsis"
        static let menuColor: UIColor = .systemPink
        static let menuAccessibilityLabel: String = "Wish actions"
    }

    private let wishLabel: UILabel = UILabel()
    private let menuButton: UIButton = UIButton(type: .system)

    // MARK: - Lifecycle

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        wishLabel.text = nil
        menuButton.menu = nil
    }

    func configure(with wish: String, menu: UIMenu) {
        wishLabel.text = wish
        menuButton.menu = menu
    }

    private func configureUI() {
        selectionStyle = .none
        backgroundColor = .clear

        let wrap = UIView()
        contentView.addSubview(wrap)

        wrap.translatesAutoresizingMaskIntoConstraints = false
        wrap.backgroundColor = Constants.wrapColor
        wrap.layer.cornerRadius = Constants.wrapRadius

        wrap.addSubview(wishLabel)
        wishLabel.translatesAutoresizingMaskIntoConstraints = false
        wishLabel.textAlignment = .center
        wishLabel.numberOfLines = 0

        wrap.addSubview(menuButton)
        menuButton.translatesAutoresizingMaskIntoConstraints = false
        menuButton.setImage(UIImage(systemName: Constants.menuIcon), for: .normal)
        menuButton.tintColor = Constants.menuColor
        menuButton.accessibilityLabel = Constants.menuAccessibilityLabel
        menuButton.showsMenuAsPrimaryAction = true

        let heightConstraint = wrap.heightAnchor.constraint(
            greaterThanOrEqualToConstant: Constants.menuButtonSize
        )

        heightConstraint.priority = Constants.wrapHeightPriority

        NSLayoutConstraint.activate([
            wrap.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Constants.wrapOffsetV),
            wrap.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Constants.wrapOffsetV),
            wrap.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.wrapOffsetH),
            wrap.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.wrapOffsetH),
            heightConstraint,

            wishLabel.topAnchor.constraint(equalTo: wrap.topAnchor, constant: Constants.wishLabelOffset),
            wishLabel.bottomAnchor.constraint(equalTo: wrap.bottomAnchor, constant: -Constants.wishLabelOffset),
            wishLabel.leadingAnchor.constraint(equalTo: wrap.leadingAnchor, constant: Constants.labelHorizontalOffset),
            wishLabel.trailingAnchor.constraint(equalTo: wrap.trailingAnchor, constant: -Constants.labelHorizontalOffset),

            menuButton.centerYAnchor.constraint(equalTo: wrap.centerYAnchor),
            menuButton.trailingAnchor.constraint(equalTo: wrap.trailingAnchor, constant: -Constants.menuButtonOffset),
            menuButton.widthAnchor.constraint(equalToConstant: Constants.menuButtonSize),
            menuButton.heightAnchor.constraint(equalToConstant: Constants.menuButtonSize)
        ])
    }
}
