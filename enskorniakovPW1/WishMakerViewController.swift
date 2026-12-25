import UIKit

final class WishMakerViewController: UIViewController, UIColorPickerViewControllerDelegate {
    private enum Constants {
        static let backgroundColor: UIColor = .systemPink

        static let title = "WishMaker"
        static let titleFont = UIFont.systemFont(ofSize: 32, weight: .bold)
        static let titleColor = UIColor(red: 1.0, green: 0.95, blue: 0.85, alpha: 1.0)
        static let titleTop: CGFloat = 30
        static let titleLeading: CGFloat = 20

        static let description = "Make a wish!"
        static let descriptionTop: CGFloat = 20

        static let sliderMin: Double = 0
        static let sliderMax: Double = 1

        static let red = "Red"
        static let green = "Green"
        static let blue = "Blue"

        static let stackRadius: CGFloat = 20
        static let stackBottom: CGFloat = -40
        static let stackLeading: CGFloat = 20

        static let colorAlpha: CGFloat = 1

        static let buttonHeight: CGFloat = 44
        static let buttonRadius: CGFloat = 12
        static let buttonSpacing: CGFloat = -12
        static let buttonBackgroundColor: UIColor = .white
        static let buttonFont = UIFont.systemFont(ofSize: 14)

        static let randomButtonTitle = "Random Color"
        static let hexButtonTitle = "HEX"
        static let pickerButtonTitle = "Color Picker"

        static let hideControlsTitle = "Hide Controls"
        static let showControlsTitle = "Show Controls"

        static let hexAlertTitle = "Enter HEX Color"
        static let hexAlertMessage = "Enter six hexadecimal digits"
        static let hexPlaceholder = "#FF5733"
        static let hexPrefix = "#"
        static let hexLength = 6
        static let hexRadix = 16
        static let hexMask: UInt32 = 0xFF
        static let hexRedShift = 16
        static let hexGreenShift = 8

        static let applyTitle = "Apply"
        static let cancelTitle = "Cancel"

        static let darkTextColor: UIColor = .black
        static let lightTextColor: UIColor = .white

        static let redWeight: CGFloat = 0.299
        static let greenWeight: CGFloat = 0.587
        static let blueWeight: CGFloat = 0.114
        static let brightnessThreshold: CGFloat = 0.5
        
        static let buttonBottom: CGFloat = -40
        static let buttonSide: CGFloat = 20
        static let buttonText: String = "My wishes"
        static let buttonTitleColor: UIColor = .systemPink
    }

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let addWishButton: UIButton = UIButton(type: .system)

    private let sliderRed = CustomSlider(
        title: Constants.red,
        min: Constants.sliderMin,
        max: Constants.sliderMax
    )

    private let sliderBlue = CustomSlider(
        title: Constants.blue,
        min: Constants.sliderMin,
        max: Constants.sliderMax
    )

    private let sliderGreen = CustomSlider(
        title: Constants.green,
        min: Constants.sliderMin,
        max: Constants.sliderMax
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }

    func colorPickerViewController(
        _ viewController: UIColorPickerViewController,
        didSelect color: UIColor,
        continuously: Bool
    ) {
        applyColor(color)
    }

    private func configureUI() {
        configureTitle()
        configureDescription()
        configureAddWishButton()
        configureSliders()
        applyColor(Constants.backgroundColor)
    }
    
    private func configureAddWishButton() {
        view.addSubview(addWishButton)
        addWishButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            addWishButton.heightAnchor.constraint(equalToConstant: Constants.buttonHeight),
            addWishButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: Constants.buttonBottom),
            addWishButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.buttonSide),
            addWishButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.buttonSide)
        ])

        addWishButton.backgroundColor = Constants.buttonBackgroundColor
        addWishButton.setTitleColor(Constants.buttonTitleColor, for: .normal)
        addWishButton.setTitle(Constants.buttonText, for: .normal)
        addWishButton.layer.cornerRadius = Constants.buttonRadius
        addWishButton.addTarget(self, action: #selector(addWishButtonPressed), for: .touchUpInside)
    }

    @objc
    private func addWishButtonPressed() {
        present(WishStoringViewController(), animated: true)
    }

    private func configureTitle() {
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = Constants.title
        titleLabel.font = Constants.titleFont
        titleLabel.textColor = Constants.titleColor
        titleLabel.textAlignment = .center

        view.addSubview(titleLabel)

        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            titleLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: Constants.titleLeading
            ),
            titleLabel.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: Constants.titleTop
            )
        ])
    }

    private func configureDescription() {
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.text = Constants.description
        descriptionLabel.textAlignment = .center

        view.addSubview(descriptionLabel)

        NSLayoutConstraint.activate([
            descriptionLabel.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            descriptionLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: Constants.titleLeading
            ),
            descriptionLabel.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor,
                constant: Constants.descriptionTop
            )
        ])
    }

    private func configureSliders() {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.layer.cornerRadius = Constants.stackRadius
        stack.clipsToBounds = true
        stack.backgroundColor = Constants.buttonBackgroundColor

        view.addSubview(stack)

        for slider in [sliderRed, sliderBlue, sliderGreen] {
            stack.addArrangedSubview(slider)
        }

        let updateColor: (Double) -> Void = { [weak self] _ in
            self?.updateBackgroundFromSliders()
        }

        sliderRed.valueChanged = updateColor
        sliderBlue.valueChanged = updateColor
        sliderGreen.valueChanged = updateColor

        let randomButton = makeButton(
            title: Constants.randomButtonTitle
        )

        randomButton.addAction(UIAction { [weak self] _ in
            self?.setRandomColor()
        }, for: .touchUpInside)

        let hexButton = makeButton(
            title: Constants.hexButtonTitle
        )

        hexButton.addAction(UIAction { [weak self] _ in
            self?.showHexInput()
        }, for: .touchUpInside)

        let pickerButton = makeButton(
            title: Constants.pickerButtonTitle
        )

        pickerButton.addAction(UIAction { [weak self] _ in
            self?.showColorPicker()
        }, for: .touchUpInside)

        let buttonsStack = UIStackView(
            arrangedSubviews: [
                randomButton,
                hexButton,
                pickerButton
            ]
        )

        buttonsStack.axis = .horizontal
        buttonsStack.distribution = .fillEqually

        stack.addArrangedSubview(buttonsStack)

        buttonsStack.heightAnchor.constraint(
            equalToConstant: Constants.buttonHeight
        ).isActive = true

        let toggleButton = makeButton(
            title: Constants.hideControlsTitle
        )

        toggleButton.translatesAutoresizingMaskIntoConstraints = false
        toggleButton.layer.cornerRadius = Constants.buttonRadius

        view.addSubview(toggleButton)

        toggleButton.addAction(UIAction {
            [weak stack, weak toggleButton] _ in

            guard let stack, let toggleButton else { return }

            stack.isHidden.toggle()

            toggleButton.setTitle(
                stack.isHidden
                    ? Constants.showControlsTitle
                    : Constants.hideControlsTitle,
                for: .normal
            )
        }, for: .touchUpInside)

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            stack.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: Constants.stackLeading
            ),
            stack.bottomAnchor.constraint(
                equalTo: toggleButton.topAnchor,
                constant: Constants.buttonSpacing
            ),

            toggleButton.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            toggleButton.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: Constants.stackLeading
            ),
            toggleButton.bottomAnchor.constraint(
                equalTo: addWishButton.topAnchor,
                constant: Constants.buttonSpacing
            ),
            toggleButton.heightAnchor.constraint(
                equalToConstant: Constants.buttonHeight
            )
        ])
    }

    private func makeButton(title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.backgroundColor = Constants.buttonBackgroundColor
        button.titleLabel?.font = Constants.buttonFont
        button.titleLabel?.adjustsFontSizeToFitWidth = true

        return button
    }

    private func updateBackgroundFromSliders() {
        let red = CGFloat(sliderRed.slider.value)
        let green = CGFloat(sliderGreen.slider.value)
        let blue = CGFloat(sliderBlue.slider.value)

        view.backgroundColor = UIColor(
            red: red,
            green: green,
            blue: blue,
            alpha: Constants.colorAlpha
        )

        let brightness =
            red * Constants.redWeight +
            green * Constants.greenWeight +
            blue * Constants.blueWeight

        let isLight = brightness > Constants.brightnessThreshold

        titleLabel.textColor = isLight
            ? Constants.darkTextColor
            : Constants.titleColor

        descriptionLabel.textColor = isLight
            ? Constants.darkTextColor
            : Constants.lightTextColor
    }

    private func applyColor(_ color: UIColor) {
        var red: CGFloat = .zero
        var green: CGFloat = .zero
        var blue: CGFloat = .zero

        let resolvedColor = color.resolvedColor(
            with: traitCollection
        )

        guard resolvedColor.getRed(
            &red,
            green: &green,
            blue: &blue,
            alpha: nil
        ) else { return }

        sliderRed.slider.value = normalizedValue(red)
        sliderGreen.slider.value = normalizedValue(green)
        sliderBlue.slider.value = normalizedValue(blue)

        updateBackgroundFromSliders()
    }

    private func normalizedValue(_ value: CGFloat) -> Float {
        min(
            max(Float(value), Float(Constants.sliderMin)),
            Float(Constants.sliderMax)
        )
    }

    private func setRandomColor() {
        let range = Float(Constants.sliderMin)...Float(Constants.sliderMax)

        sliderRed.slider.value = Float.random(in: range)
        sliderGreen.slider.value = Float.random(in: range)
        sliderBlue.slider.value = Float.random(in: range)

        updateBackgroundFromSliders()
    }

    private func showColorPicker() {
        let picker = UIColorPickerViewController()
        picker.delegate = self
        picker.supportsAlpha = false
        picker.selectedColor =
            view.backgroundColor ?? Constants.backgroundColor

        present(picker, animated: true)
    }

    private func showHexInput() {
        let alert = UIAlertController(
            title: Constants.hexAlertTitle,
            message: Constants.hexAlertMessage,
            preferredStyle: .alert
        )

        alert.addTextField { textField in
            textField.placeholder = Constants.hexPlaceholder
            textField.autocapitalizationType = .allCharacters
            textField.autocorrectionType = .no
        }

        guard let textField = alert.textFields?.first else {
            return
        }

        let applyAction = UIAlertAction(
            title: Constants.applyTitle,
            style: .default
        ) { [weak self, weak textField] _ in

            guard let self,
                  let text = textField?.text,
                  let color = self.colorFromHex(text) else {
                return
            }

            self.applyColor(color)
        }

        applyAction.isEnabled = false

        textField.addAction(UIAction {
            [weak self, weak textField, weak applyAction] _ in

            guard let text = textField?.text else { return }

            applyAction?.isEnabled =
                self?.colorFromHex(text) != nil

        }, for: .editingChanged)

        alert.addAction(UIAlertAction(
            title: Constants.cancelTitle,
            style: .cancel
        ))

        alert.addAction(applyAction)

        present(alert, animated: true)
    }

    private func colorFromHex(_ text: String) -> UIColor? {
        var hex = text.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        if hex.hasPrefix(Constants.hexPrefix) {
            hex.removeFirst()
        }

        guard hex.count == Constants.hexLength,
              hex.allSatisfy({ $0.isHexDigit }),
              let value = UInt32(
                hex,
                radix: Constants.hexRadix
              ) else {
            return nil
        }

        let red = CGFloat(
            (value >> Constants.hexRedShift) & Constants.hexMask
        ) / CGFloat(Constants.hexMask)

        let green = CGFloat(
            (value >> Constants.hexGreenShift) & Constants.hexMask
        ) / CGFloat(Constants.hexMask)

        let blue = CGFloat(
            value & Constants.hexMask
        ) / CGFloat(Constants.hexMask)

        return UIColor(
            red: red,
            green: green,
            blue: blue,
            alpha: Constants.colorAlpha
        )
    }
}
