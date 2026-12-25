import UIKit

final class EditWishViewController: UIViewController {
    private enum Constants {
        static let title: String = "Edit wish"
        static let saveTitle: String = "Save"
        static let cancelTitle: String = "Cancel"

        static let cardWidth: CGFloat = 320
        static let cardRadius: CGFloat = 20
        static let textRadius: CGFloat = 10
        static let offset: CGFloat = 16
        static let spacing: CGFloat = 12
        static let screenMargin: CGFloat = 24
        static let buttonHeight: CGFloat = 44
        static let textHeight: CGFloat = 80
        static let dimOpacity: CGFloat = 0.35

        static let accentColor: UIColor = .systemPink
        static let textFont: UIFont = UIFont.systemFont(ofSize: 16)
    }

    var onSave: ((String) -> Void)?

    private let initialWish: String
    private let textView: UITextView = UITextView()
    private let saveButton: UIButton = UIButton(type: .system)
    private let cancelButton: UIButton = UIButton(type: .system)

    // MARK: - Lifecycle

    init(wish: String) {
        initialWish = wish
        super.init(nibName: nil, bundle: nil)

        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }

    private func configureUI() {
        view.backgroundColor = UIColor.black.withAlphaComponent(Constants.dimOpacity)

        let card = UIView()
        card.backgroundColor = .systemBackground
        card.layer.cornerRadius = Constants.cardRadius
        card.translatesAutoresizingMaskIntoConstraints = false

        let title = UILabel()
        title.text = Constants.title
        title.font = UIFont.preferredFont(forTextStyle: .headline)
        title.textAlignment = .center

        textView.text = initialWish
        textView.font = Constants.textFont
        textView.backgroundColor = .secondarySystemBackground
        textView.layer.cornerRadius = Constants.textRadius

        cancelButton.setTitle(Constants.cancelTitle, for: .normal)
        cancelButton.setTitleColor(Constants.accentColor, for: .normal)
        cancelButton.addTarget(self, action: #selector(cancelPressed), for: .touchUpInside)

        var saveConfiguration = UIButton.Configuration.filled()
        saveConfiguration.title = Constants.saveTitle
        saveConfiguration.baseBackgroundColor = Constants.accentColor
        saveConfiguration.baseForegroundColor = .white
        saveConfiguration.cornerStyle = .medium

        saveButton.configuration = saveConfiguration
        saveButton.addTarget(self, action: #selector(savePressed), for: .touchUpInside)

        let buttons = UIStackView(arrangedSubviews: [cancelButton, saveButton])
        buttons.axis = .horizontal
        buttons.distribution = .fillEqually
        buttons.spacing = Constants.spacing

        let stack = UIStackView(arrangedSubviews: [title, textView, buttons])
        stack.axis = .vertical
        stack.spacing = Constants.spacing
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(card)
        card.addSubview(stack)

        let availableArea = UILayoutGuide()
        view.addLayoutGuide(availableArea)

        let preferredWidth = card.widthAnchor.constraint(equalToConstant: Constants.cardWidth)
        preferredWidth.priority = .defaultHigh

        NSLayoutConstraint.activate([
            availableArea.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            availableArea.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor),
            availableArea.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            availableArea.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            card.centerXAnchor.constraint(equalTo: availableArea.centerXAnchor),
            card.centerYAnchor.constraint(equalTo: availableArea.centerYAnchor),
            card.leadingAnchor.constraint(greaterThanOrEqualTo: view.safeAreaLayoutGuide.leadingAnchor, constant: Constants.screenMargin),
            card.trailingAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -Constants.screenMargin),
            preferredWidth,

            stack.topAnchor.constraint(equalTo: card.topAnchor, constant: Constants.offset),
            stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -Constants.offset),
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: Constants.offset),
            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -Constants.offset),

            textView.heightAnchor.constraint(equalToConstant: Constants.textHeight),
            buttons.heightAnchor.constraint(equalToConstant: Constants.buttonHeight)
        ])
    }

    @objc
    private func savePressed() {
        let wish = (textView.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)

        guard !wish.isEmpty else { return }

        onSave?(wish)
        dismiss(animated: true)
    }

    @objc
    private func cancelPressed() {
        dismiss(animated: true)
    }
}
