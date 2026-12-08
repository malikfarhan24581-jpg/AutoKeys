import UIKit

class KeyboardViewController: UIInputViewController {
    var numbersMode = false
    let root = UIStackView()

    let alpha: [[Character]] = [Array("qwertyuiop"), Array("asdfghjkl"), Array("zxcvbnm")]
    let nums: [[Character]] = [Array("1234567890"), Array("-/:;()$&@\""), Array(".,?!'")]

    override func viewDidLoad() {
        super.viewDidLoad()
        let h = view.heightAnchor.constraint(equalToConstant: 290)
        h.priority = .defaultHigh
        h.isActive = true
        root.axis = .vertical
        root.spacing = 6
        root.distribution = .fillEqually
        root.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(root)
        NSLayoutConstraint.activate([
            root.topAnchor.constraint(equalTo: view.topAnchor, constant: 4),
            root.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -4),
            root.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 3),
            root.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -3)
        ])
        build()
    }

    func key(_ t: String, bg: UIColor = .systemGray4, fg: UIColor = .label,
             size: CGFloat = 22, _ act: @escaping () -> Void) -> UIButton {
        let b = UIButton(type: .system)
        b.setTitle(t, for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: size, weight: .medium)
        b.setTitleColor(fg, for: .normal)
        b.backgroundColor = bg
        b.layer.cornerRadius = 7
        b.addAction(UIAction { _ in act() }, for: .touchDown)
        return b
    }

    func build() {
        root.arrangedSubviews.forEach { $0.removeFromSuperview() }
        let rows = numbersMode ? nums : alpha

        for (i, r) in rows.enumerated() {
            let s = UIStackView()
            s.axis = .horizontal
            s.spacing = 5
            s.distribution = .fillEqually
            for c in r {
                s.addArrangedSubview(key(String(c)) { [weak self] in
                    self?.textDocumentProxy.insertText(String(c))
                })
            }
            if i == 2 {
                s.addArrangedSubview(key("⌫") { [weak self] in
                    self?.textDocumentProxy.deleteBackward()
                })
            }
            root.addArrangedSubview(s)
        }

        // Neeche wali row: 123, space, BADA SEND
        let bottom = UIStackView()
        bottom.axis = .horizontal
        bottom.spacing = 5
        let toggle = key(numbersMode ? "ABC" : "123") { [weak self] in
            guard let self = self else { return }
            self.numbersMode.toggle()
            self.build()
        }
        let space = key("space") { [weak self] in
            self?.textDocumentProxy.insertText(" ")
        }
        let send = key("SEND", bg: .systemBlue, fg: .white, size: 26) { [weak self] in
            self?.textDocumentProxy.insertText("\n")
        }
        toggle.widthAnchor.constraint(equalToConstant: 60).isActive = true
        send.widthAnchor.constraint(equalToConstant: 140).isActive = true
        bottom.addArrangedSubview(toggle)
        bottom.addArrangedSubview(space)
        bottom.addArrangedSubview(send)
        root.addArrangedSubview(bottom)
    }
}
