import UIKit

final class CustomSlider: UIView {
    private enum Constants {
        static let backgroundColor: UIColor = .white
        static let titleColor: UIColor = .black
        static let sliderTop: CGFloat = 10
        static let horizontalPadding: CGFloat = 20
        static let titleBottom: CGFloat = -10
        static let coderError = "init(coder:) has not been implemented"
    }

    var valueChanged: ((Double) -> Void)?

    var slider = UISlider()
    var titleView = UILabel()

    init(title: String, min: Double, max: Double) {
        super.init(frame: .zero)

        titleView.text = title
        titleView.textColor = Constants.titleColor

        slider.minimumValue = Float(min)
        slider.maximumValue = Float(max)

        slider.addAction(UIAction { [weak self] _ in
            self?.sliderValueChanged()
        }, for: .valueChanged)

        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError(Constants.coderError)
    }

    private func configureUI() {
        backgroundColor = Constants.backgroundColor
        translatesAutoresizingMaskIntoConstraints = false

        for view in [slider, titleView] {
            addSubview(view)
            view.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            slider.centerXAnchor.constraint(
                equalTo: centerXAnchor
            ),
            slider.topAnchor.constraint(
                equalTo: topAnchor,
                constant: Constants.sliderTop
            ),
            slider.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.horizontalPadding
            ),
            titleView.topAnchor.constraint(
                equalTo: slider.bottomAnchor
            ),
            titleView.centerXAnchor.constraint(
                equalTo: centerXAnchor
            ),
            titleView.bottomAnchor.constraint(
                equalTo: bottomAnchor,
                constant: Constants.titleBottom
            ),
            titleView.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.horizontalPadding
            )
        ])
    }

    private func sliderValueChanged() {
        valueChanged?(Double(slider.value))
    }
}
