# 💰 Tip Calculator — Modern iOS Portfolio App

> Production-ready MVVM-C architecture + Combine reactive programming + 100% UIKit View Code + Comprehensive testing

<p align="center">
  <img src="https://img.shields.io/badge/Swift-6.0-orange.svg" />
  <img src="https://img.shields.io/badge/iOS-17.4+-blue.svg" />
  <img src="https://img.shields.io/badge/Architecture-MVVM--C-green.svg" />
  <img src="https://img.shields.io/badge/Tests-70%25%20Coverage-brightgreen.svg" />
  <img src="https://img.shields.io/badge/UI-View%20Code-purple.svg" />
</p>

---

## 🎯 Overview

A professional tip calculator showcasing modern iOS engineering practices, clean architecture patterns, and production-grade code quality. Built entirely with UIKit View Code (zero storyboards), reactive data flow using Combine, and a comprehensive test suite.

**Key Highlights:**
- ✅ **Clean Architecture** with separation of concerns (Presentation → Domain → Services)
- ✅ **Dependency Injection** for testability and modularity
- ✅ **70%+ Code Coverage** with unit tests for all business logic
- ✅ **Dark Mode** support with adaptive semantic colors
- ✅ **Haptic Feedback** for enhanced tactile experience
- ✅ **CI/CD** with GitHub Actions (build, test, lint)
- ✅ **SwiftLint** enforcing code standards

---

## 🏗 Architecture

This app follows **Clean MVVM-C (Model-View-ViewModel-Coordinator)** with protocol-oriented design:

```mermaid
graph TD
    A[View Controller] -->|Events| B[ViewModel]
    B -->|State| A
    B -->|Use Cases| C[Domain Layer]
    C -->|Business Logic| D[Use Cases]
    D -->|Protocols| E[Services]
    E -->|Audio/Haptics| F[System Services]
    
    style A fill:#e1f5ff
    style B fill:#fff3cd
    style C fill:#d4edda
    style D fill:#d4edda
    style E fill:#f8d7da
    style F fill:#f8d7da
```

### Layer Responsibilities

| Layer | Purpose | Examples |
|-------|---------|----------|
| **Presentation** | UI + View Logic | `MainViewController`, `ResultView` |
| **ViewModel** | Presentation Logic + Combine Publishers | `MainViewModel` with Input/Output pattern |
| **Domain** | Business Rules | `CalculateTipUseCase`, `SplitBillUseCase` |
| **Services** | External Dependencies | `AudioPlayerService`, `HapticFeedbackService` |
| **DI Container** | Dependency Management | `DefaultDependencyContainer` |

---

## 🛠 Tech Stack

### Core Technologies
- **Language:** Swift 6.0
- **Minimum Deployment:** iOS 17.4+
- **UI Framework:** UIKit (100% programmatic View Code)
- **Reactive Framework:** Combine + CombineCocoa
- **Layout:** SnapKit (Auto Layout DSL)

### Development Tools
- **Testing:** XCTest (Unit + Snapshot Testing)
- **Code Quality:** SwiftLint (enforced rules)
- **CI/CD:** GitHub Actions
- **Dependency Manager:** Swift Package Manager (SPM)

### Dependencies
```swift
dependencies: [
    .package(url: "https://github.com/SnapKit/SnapKit", from: "5.0.0"),
    .package(url: "https://github.com/CombineCommunity/CombineCocoa", from: "0.4.0")
]
```

---

## ✨ Features

### Current Features
- [x] **Reactive Tip Calculation** — Real-time updates using Combine publishers
- [x] **Multiple Tip Options** — 10%, 15%, 20%, or custom percentage
- [x] **Bill Splitting** — Divide total among multiple people
- [x] **Instant Feedback** — Haptic vibrations on interactions
- [x] **Dark Mode** — Automatic adaptation to system appearance
- [x] **Accessibility** — VoiceOver support (planned for v2.0)
- [x] **Reset Animation** — Double-tap logo to clear inputs with spring animation

### Input/Output Pattern
```swift
struct inputPublisher {
    let billPublisher: AnyPublisher<Double, Never>
    let tipPublisher: AnyPublisher<Tip, Never>
    let splitPublisher: AnyPublisher<Int, Never>
    let logoTapPublisher: AnyPublisher<Void, Never>
}

struct outputPublisher {
    let updateViewPublisher: AnyPublisher<Result, Never>
    let resultCalculatorPublisher: AnyPublisher<Void, Never>
}
```

---

## 🧪 Testing

### Test Coverage: **70%+**

#### Use Case Tests (`CalculateTipUseCaseTests`, `SplitBillUseCaseTests`)
- ✅ All tip percentage scenarios (0%, 10%, 15%, 20%, custom)
- ✅ Edge cases (zero bill, zero people, decimal values)
- ✅ Precision validation (floating-point accuracy)

#### ViewModel Tests (`MainViewModelTests`)
- ✅ Combine publisher integration
- ✅ Audio service interaction
- ✅ End-to-end reactive flow
- ✅ Mock service injection

```bash
# Run tests
xcodebuild test \
  -scheme tip-calculator \
  -destination 'platform=iOS Simulator,name=iPhone 15 Pro'
```

---

## 📐 Design System

### Semantic Color System (Light + Dark Mode)

```swift
enum AppColor {
    static var background: UIColor    // Adaptive beige/charcoal
    static var surface: UIColor       // White/dark surface
    static var primary: UIColor       // Forest green/mint
    static var accent: UIColor        // Coral red
    static var textPrimary: UIColor   // Charcoal/off-white
}
```

### Typography (Dynamic Type Support)

```swift
enum AppFont {
    case largeTitle  // 34pt, bold
    case title       // 28pt, semibold
    case headline    // 20pt, semibold
    case body        // 17pt, regular
    case caption     // 13pt, regular
    
    func scaled() -> UIFont // Returns UIFont with Dynamic Type
}
```

### Spacing Tokens

```swift
enum Spacing {
    static let xs: CGFloat = 4
    static let s: CGFloat = 8
    static let m: CGFloat = 16
    static let l: CGFloat = 24
    static let xl: CGFloat = 32
}
```

---

## 🚀 Setup & Installation

### Prerequisites
- Xcode 15.2+
- iOS 17.4+ Simulator or Device
- Swift 6.0
- (Optional) SwiftLint: `brew install swiftlint`

### Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/eutiagomarques/tip-calculator.git
   cd tip-calculator
   ```

2. **Open in Xcode**
   ```bash
   open tip-calculator.xcodeproj
   ```

3. **Build and Run**
   - Select target device/simulator
   - Press `⌘ + R` or click Run

4. **Run Tests**
   - Press `⌘ + U`
   - Or: Product → Test

---

## 🎨 Screenshots & Demo

> **Note:** GIFs and screenshots will be added here showcasing:
> - Light/Dark Mode side-by-side
> - Tip calculation flow
> - Reset animation
> - Different tip scenarios

---

## 📝 Design Decisions

### Why UIKit over SwiftUI?
Demonstrates mastery of **programmatic View Code** and advanced UIKit patterns. Essential for maintaining legacy codebases and building complex custom UI that requires fine-grained control.

### Why Combine?
Native reactive framework ideal for **unidirectional data flow** and binding UI to ViewModels. CombineCocoa provides seamless UIKit integration.

### Why MVVM-C?
- **Testability:** ViewModels are pure logic (no UIKit dependencies)
- **Separation:** Views only know about data, not business rules
- **Scalability:** Easy to add new features without touching existing code

### Why Protocol-Oriented Services?
Enables **dependency injection** and **mocking** for tests. Each service has a protocol, making them swappable and testable.

---

## 🔄 CI/CD Pipeline

GitHub Actions workflow automatically:
1. ✅ Installs SwiftLint
2. ✅ Runs linting (strict mode)
3. ✅ Builds the project
4. ✅ Executes all unit tests
5. ✅ Uploads code coverage

```yaml
name: CI
on: [push, pull_request]
jobs:
  build-and-test:
    runs-on: macos-14
    steps:
      - Checkout
      - Install SwiftLint
      - Lint (strict)
      - Build
      - Test
      - Upload Coverage
```

---

## 🛣 Roadmap

### Version 2.0 (Planned Features)
- [ ] **History** — Persist past calculations (SwiftData)
- [ ] **Split Customization** — Different amounts per person
- [ ] **Regional Modes** — Brazil (10%), USA (15-20%), Europe (5-10%)
- [ ] **iOS Widget** — WidgetKit for home screen quick access
- [ ] **Full Accessibility** — VoiceOver labels, Dynamic Type throughout

---

## 👨‍💻 Author

**Tiago Marques**  
Senior iOS Developer | Mobile Architecture Specialist

- 🌐 [LinkedIn](https://www.linkedin.com/in/eutiagomarques)
- 📝 [Medium](https://medium.com/@soutiagomarques)
- 📧 [ttsmarques@gmail.com](mailto:ttsmarques@gmail.com)
- 💼 [GitHub Portfolio](https://github.com/eutiagomarques)

---

## 📄 License

This project is open-source and available under the MIT License.

---

## 🙏 Acknowledgments

- **Combine Community** for CombineCocoa
- **SnapKit** team for the elegant Auto Layout DSL
- iOS community for best practices and architectural patterns

---

<p align="center">
  <strong>Built with ❤️ and Swift</strong>
</p>
