import Foundation


struct SwiftUISimulation {

    var inputText: String = ""
    var resultText: String = "Result will appear here"

    mutating func onButtonTap() {
        if inputText.trimmingCharacters(in: .whitespaces).isEmpty {
            resultText = "Please enter something."
        } else {
            resultText = "Hello, \(inputText)!"
        }
    }

    func body() -> String {
        return """
        ┌──────────────────────────────────────┐
        │  SwiftUI Screen                      │
        ├──────────────────────────────────────┤
        │                                      │
        │  Greeting App            (Title)     │
        │                                      │
        │  [ \(padRight(inputText, 28)) ]  (TextField)  │
        │                                      │
        │  [ Greet ]               (Button)    │
        │                                      │
        │  \(padRight(resultText, 30))  (Text)     │
        │                                      │
        └──────────────────────────────────────┘
        """
    }

    private func padRight(_ text: String, _ width: Int) -> String {
        if text.count >= width { return String(text.prefix(width)) }
        return text + String(repeating: " ", count: width - text.count)
    }
}


let swiftUICode = """

--- SwiftUI Implementation ---

struct GreetingView: View {
    @State private var nameInput: String = ""
    @State private var resultText: String = "Result will appear here"

    var body: some View {
        VStack(spacing: 20) {
            Text("Greeting App")
                .font(.largeTitle)

            TextField("Enter your name", text: $nameInput)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)

            Button("Greet") {
                if nameInput.trimmingCharacters(in: .whitespaces).isEmpty {
                    resultText = "Please enter something."
                } else {
                    resultText = "Hello, \\(nameInput)!"
                }
            }

            Text(resultText)
                .font(.title2)
        }
        .padding()
    }
}

Lines of code: ~25
"""


let uiKitCode = """

--- UIKit Implementation ---

class GreetingViewController: UIViewController {
    let titleLabel = UILabel()
    let nameField = UITextField()
    let greetButton = UIButton(type: .system)
    let resultLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        titleLabel.text = "Greeting App"
        titleLabel.font = UIFont.systemFont(ofSize: 34, weight: .bold)
        titleLabel.textAlignment = .center

        nameField.placeholder = "Enter your name"
        nameField.borderStyle = .roundedRect

        greetButton.setTitle("Greet", for: .normal)
        greetButton.addTarget(self, action: #selector(greetTapped), for: .touchUpInside)

        resultLabel.text = "Result will appear here"
        resultLabel.font = UIFont.systemFont(ofSize: 22)
        resultLabel.textAlignment = .center

        let stack = UIStackView(arrangedSubviews: [titleLabel, nameField, greetButton, resultLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }

    @objc func greetTapped() {
        let name = nameField.text ?? ""
        if name.trimmingCharacters(in: .whitespaces).isEmpty {
            resultLabel.text = "Please enter something."
        } else {
            resultLabel.text = "Hello, \\(name)!"
        }
    }
}

Lines of code: ~45
"""


print("=" .repeated(60))
print("  LAB-3: Compare UIKit and SwiftUI")
print("=" .repeated(60))

print("")
print("=== Task 1 & 2: SwiftUI Screen with @State ===")
print(swiftUICode)

var swiftUIScreen = SwiftUISimulation()
print("Initial state:")
print(swiftUIScreen.body())

swiftUIScreen.inputText = "Shyam"
swiftUIScreen.onButtonTap()
print("After entering 'Shyam' and tapping Greet:")
print(swiftUIScreen.body())

assert(swiftUIScreen.resultText == "Hello, Shyam!", "SwiftUI state update failed")

swiftUIScreen.inputText = ""
swiftUIScreen.onButtonTap()
assert(swiftUIScreen.resultText == "Please enter something.", "SwiftUI empty validation failed")


print("")
print("=== Task 3: UIKit Screen with Target-Action ===")
print(uiKitCode)

struct UIKitSimulation {
    var textFieldText: String = ""
    var labelText: String = "Result will appear here"

    mutating func greetTapped() {
        let name = textFieldText.trimmingCharacters(in: .whitespaces)
        if name.isEmpty {
            labelText = "Please enter something."
        } else {
            labelText = "Hello, \(name)!"
        }
    }
}

var uiKitScreen = UIKitSimulation()
uiKitScreen.textFieldText = "Amit"
uiKitScreen.greetTapped()
print("UIKit simulation — entered 'Amit', tapped Greet:")
print("  resultLabel.text = \"\(uiKitScreen.labelText)\"")
assert(uiKitScreen.labelText == "Hello, Amit!", "UIKit action update failed")

uiKitScreen.textFieldText = "   "
uiKitScreen.greetTapped()
assert(uiKitScreen.labelText == "Please enter something.", "UIKit empty validation failed")


print("")
print("=== Task 4: Detailed Comparison ===")
print("")

let comparison = """
┌────────────────────┬───────────────────────────────┬───────────────────────────────┐
│ Aspect             │ SwiftUI                       │ UIKit                         │
├────────────────────┼───────────────────────────────┼───────────────────────────────┤
│ Paradigm           │ Declarative                   │ Imperative                    │
├────────────────────┼───────────────────────────────┼───────────────────────────────┤
│ Lines of code      │ ~25 for same screen           │ ~45 for same screen           │
├────────────────────┼───────────────────────────────┼───────────────────────────────┤
│ State updates      │ @State triggers automatic     │ Manual: update label.text     │
│                    │ re-render of body             │ inside action method          │
├────────────────────┼───────────────────────────────┼───────────────────────────────┤
│ Layout approach    │ VStack/HStack/ZStack          │ Auto Layout constraints or    │
│                    │ composable containers         │ UIStackView + anchors         │
├────────────────────┼───────────────────────────────┼───────────────────────────────┤
│ Previews           │ Built-in Canvas preview       │ No native preview; must run   │
│                    │ with #Preview macro           │ simulator or use storyboards  │
├────────────────────┼───────────────────────────────┼───────────────────────────────┤
│ Interoperability   │ UIViewRepresentable wraps     │ UIHostingController embeds    │
│                    │ UIKit views in SwiftUI        │ SwiftUI views in UIKit        │
├────────────────────┼───────────────────────────────┼───────────────────────────────┤
│ Learning curve     │ Lower for new developers      │ Steeper; more boilerplate     │
├────────────────────┼───────────────────────────────┼───────────────────────────────┤
│ Platform support   │ iOS 13+, macOS 10.15+         │ All iOS versions              │
├────────────────────┼───────────────────────────────┼───────────────────────────────┤
│ Animation          │ .animation() modifier         │ UIView.animate() blocks       │
├────────────────────┼───────────────────────────────┼───────────────────────────────┤
│ Data binding       │ @State, @Binding, @Observable │ Delegation, KVO, closures     │
└────────────────────┴───────────────────────────────┴───────────────────────────────┘
"""

print(comparison)

let aspects = [
    ("Code volume", "SwiftUI ~25 lines", "UIKit ~45 lines"),
    ("State management", "Automatic via @State", "Manual target-action"),
    ("Layout", "Declarative stacks", "Constraint-based"),
    ("Previews", "Native Canvas", "Requires simulator"),
    ("Interop", "UIViewRepresentable", "UIHostingController")
]

assert(aspects.count == 5, "Should compare 5 aspects")

for (aspect, swiftui, uikit) in aspects {
    print("  \(aspect): SwiftUI=\(swiftui) | UIKit=\(uikit)")
}


print("")
print("=== Task 5: Recommendation ===")
print("")

let recommendation = """
When to choose SwiftUI:
  - New projects targeting iOS 15+ or later.
  - Small to medium teams wanting faster iteration with live previews.
  - Apps where rapid prototyping and clean state management matter.
  - Cross-platform Apple apps (iOS, macOS, watchOS, tvOS from one codebase).

When to choose UIKit:
  - Projects that must support iOS 12 or earlier.
  - Large existing codebases already built on UIKit.
  - Apps requiring advanced UIKit-only features (e.g., complex collection
    view layouts, custom view-controller transitions).
  - Teams with deep UIKit expertise and tight deadlines.

Hybrid approach:
  - Most real-world projects benefit from mixing both. Use SwiftUI for new
    screens and embed existing UIKit components via UIViewRepresentable.
  - Gradually migrate UIKit screens by wrapping SwiftUI views in
    UIHostingController.
"""

print(recommendation)


print("")
print("=== Assertions Summary ===")

assert(swiftUIScreen.resultText == "Please enter something.", "Empty input check")

var s1 = SwiftUISimulation()
s1.inputText = "Test"
s1.onButtonTap()
assert(s1.resultText == "Hello, Test!", "SwiftUI greet check")

var u1 = UIKitSimulation()
u1.textFieldText = "World"
u1.greetTapped()
assert(u1.labelText == "Hello, World!", "UIKit greet check")

var u2 = UIKitSimulation()
u2.textFieldText = ""
u2.greetTapped()
assert(u2.labelText == "Please enter something.", "UIKit empty check")

var s2 = SwiftUISimulation()
s2.inputText = "A"
s2.onButtonTap()
assert(s2.resultText == "Hello, A!", "Single char check")

var s3 = SwiftUISimulation()
s3.inputText = "   "
s3.onButtonTap()
assert(s3.resultText == "Please enter something.", "Whitespace-only check")

print("All assertions passed.")


extension String {
    func repeated(_ count: Int) -> String {
        return String(repeating: self, count: count)
    }
}
