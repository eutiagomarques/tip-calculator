# Tip Calculator

[![CI](https://github.com/eutiagomarques/tip-calculator/actions/workflows/ci.yml/badge.svg)](https://github.com/eutiagomarques/tip-calculator/actions/workflows/ci.yml)

An iOS app that works out the tip and splits the bill as you type.

![Three screens: a R$ 240 bill with a 10% tip, the total split between four people, and the same screen in dark mode](docs/cover.png)

<sub>The interface is in Brazilian Portuguese.</sub>

| | |
|:--|:--|
| **Platform** | iOS 17.4 or later |
| **Type** | Personal study project |
| **My role** | Sole developer |
| **Period** | Since July 2024 |
| **Technologies** | Swift, UIKit, Combine, CombineCocoa, SnapKit |
| **Store** | Not published |

## The problem

Three inputs change the same result: the bill, the tip and the number of people. The goal was to keep everything in sync without spreading calculations and screen updates across the code.

## The solution

- **MVVM with inputs and outputs.** The screen sends events to `MainViewModel` and gets back a result that is ready to show.
- **A single stream of data.** `CombineLatest3` joins bill, tip and people, and recalculates on every change.
- **Rules kept apart.** Tip and split live in two small use cases, injected into the view model and tested on their own.
- **Layout in code.** UIKit with SnapKit, in light and dark mode.

## Use of AI

In December 2026 I refactored the app with AI. The generated summary said it was complete and tested, but the version on `main` did not build and the new tests had never run. I used Claude Code to audit and repair it.

| Step | What happened |
|:--|:--|
| **The agent did** | Linked the missing tests and repaired them. Found that a bill typed with a comma, as in `12,50`, was read as zero. Completed dark mode |
| **How it was checked** | 16 unit tests, SwiftLint in strict mode, and the main flow on an iOS 26.5 simulator |

## Running it

Open `tip-calculator.xcodeproj` in Xcode, pick a simulator and press `⌘R`. Press `⌘U` to run the tests.

## Limits

- VoiceOver has not been tested.
- The bill is not saved when the app closes.

## License

[MIT](LICENSE)
