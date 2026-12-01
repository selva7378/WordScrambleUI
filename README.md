# WordScramble (UIKit) 🔤

An iOS word-building game built with **UIKit** and **Storyboards** as part of Paul Hudson's **100 Days of Swift** (Project 5).

WordScramble loads a 12,380-word dictionary (`start.txt`) from the app bundle, picks a random 8-letter root word, and challenges the player to form as many valid English anagrams as possible while validating spelling (`UITextChecker`), letter availability, duplicates, minimum length, and start-word reuse.

---

## 📱 App Scenarios

<table>
  <tr>
    <td align="center">
      <strong>Start Screen &amp; New Game Button</strong><br />
      <img src="screenshots/start.png" alt="WordScramble Start Screen" width="240" />
    </td>
    <td align="center">
      <strong>Valid Words Inserted</strong><br />
      <img src="screenshots/gameplay.png" alt="WordScramble Valid Words Screenshot" width="240" />
    </td>
  </tr>
  <tr>
    <td align="center">
      <strong>Word Too Short (&lt; 3 Letters)</strong><br />
      <img src="screenshots/short.png" alt="WordScramble Short Word Alert" width="240" />
    </td>
    <td align="center">
      <strong>Same as Start Word</strong><br />
      <img src="screenshots/same.png" alt="WordScramble Same Start Word Alert" width="240" />
    </td>
  </tr>
  <tr>
    <td colspan="2" align="center">
      <strong>Duplicate Check (Case-Insensitive)</strong><br />
      <img src="screenshots/duplicate.png" alt="WordScramble Duplicate Word Alert" width="240" />
    </td>
  </tr>
</table>

---

## ✨ Features & Challenges Completed

- **Bundle Word Loading**: Reads `start.txt` via `Bundle.main.url(forResource:withExtension:)` and `String(contentsOf:encoding: .utf8)`, filtering out trailing empty lines so every round picks a valid word.
- **Animated Row Insertion & Safe Closures**: Inserts valid words at index `0` with `tableView.insertRows(at:with:)` and captures `[weak self, weak ac]` inside `UIAlertController` submit actions to prevent retain cycles.
- **English Spell Checking**: Validates real English words using `UITextChecker` (`rangeOfMisspelledWord`).
- **Challenge 1 — Length & Start-Word Validation**:
  - Rejects words shorter than 3 characters with a tailored `"Word too short"` alert.
  - Rejects submissions identical to the root start word with a tailored `"Same as start word"` alert.
- **Challenge 2 — `showErrorMessage` Refactor**:
  - Consolidated repeated alert presentation logic into a single `showErrorMessage(title:message:)` helper called across every validation branch in `submit(_:)`.
- **Challenge 3 — `"New Game"` Restart Button**:
  - Added a `"New Game"` `UIBarButtonItem` (`navigationItem.leftBarButtonItem`) wired to `@objc func startGame()` to pick a fresh word and clear the table at any time.
- **Bonus Fix — Case-Insensitive Duplicate Check**:
  - Stores `lowerAnswer` (trimmed and lowercased) in `usedWords` instead of raw input so uppercase variants like `"SILK"` are properly caught as duplicates after `"silk"`.

---

## 🛠 Tech Stack & Concepts

- **Language:** Swift 5
- **Framework:** UIKit & Interface Builder (`Main.storyboard`)
- **Key Concepts:**
  - `UITableViewController`, `insertRows(at:with:)`, and `reloadData()`
  - `UIAlertController` text input (`addTextField()`) & `[weak self, weak ac]` capture lists
  - `UITextChecker` with UTF-16 `NSRange` bridging (`word.utf16.count`)
  - `Bundle.main` resource loading (`String(contentsOf:encoding:)`)

---

## 🚀 Getting Started

### Prerequisites

- macOS with Xcode installed
- iOS Simulator or physical iOS device

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/selva7378/WordScrambleUI.git
   cd WordScrambleUI
   ```

2. **Open the project in Xcode:**
   ```bash
   open WordScrambleUI.xcodeproj
   ```

3. **Run the App:**
   - Select your target simulator or connected iOS device in Xcode.
   - Press `Cmd + R` to build and run.

---

## 📂 Project Structure

```text
WordScrambleUI/
├── WordScrambleUI.xcodeproj       # Xcode project configuration
├── WordScrambleUI/                # Source files
│   ├── AppDelegate.swift          # Application lifecycle delegate
│   ├── SceneDelegate.swift        # Scene lifecycle delegate
│   ├── ViewController.swift       # Word Scramble game logic, validation & alerts
│   ├── start.txt                  # Root 8-letter word dictionary (12,380 entries)
│   ├── Base.lproj/
│   │   ├── Main.storyboard        # Navigation Controller & Table View scene
│   │   └── LaunchScreen.storyboard
│   ├── Assets.xcassets            # App icon & accent color
│   └── Info.plist                 # Scene & bundle configuration
├── screenshots/                   # Scenario screenshots for documentation
│   ├── start.png
│   ├── gameplay.png
│   ├── short.png
│   ├── same.png
│   └── duplicate.png
└── README.md                      # Project documentation
```

---

## 👤 Author

- **Selva Ganesh** - [GitHub](https://github.com/selva7378)
