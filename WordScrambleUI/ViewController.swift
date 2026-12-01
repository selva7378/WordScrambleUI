//
//  ViewController.swift
//  WordScrambleUI
//
//  Created by Remitbee on 30/11/26.
//

import UIKit

class ViewController: UITableViewController {
    
    var allWords = [String]()
    var usedWords = [String]()

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "New Game",
            style: .plain,
            target: self,
            action: #selector(startGame)
        )
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(promptForAnswer))

        // Do any additional setup after loading the view.
        if let startWordsURL = Bundle.main.url(forResource: "start", withExtension: "txt"),
           let startWords = try? String(contentsOf: startWordsURL, encoding: .utf8) {
            allWords = startWords
                .components(separatedBy: "\n")
                .filter { !$0.isEmpty }
        }

        if allWords.isEmpty {
            allWords = ["silkworm"]
        }
        
        startGame()
    }
    
    @objc func startGame() {
        title = allWords.randomElement()
        usedWords.removeAll(keepingCapacity: true)
        tableView.reloadData()
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return usedWords.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Word", for: indexPath)
        cell.textLabel?.text = usedWords[indexPath.row]
        return cell
    }
    
    @objc func promptForAnswer() {
        let ac = UIAlertController(title: "Enter answer", message: nil, preferredStyle: .alert)
        ac.addTextField()

        let submitAction = UIAlertAction(title: "Submit", style: .default) { [weak self, weak ac] action in
            guard let answer = ac?.textFields?[0].text else { return }
            self?.submit(answer)
        }

        ac.addAction(submitAction)
        ac.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(ac, animated: true)
    }
    
    func submit(_ answer: String) {
        let lowerAnswer = answer.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        guard let currentTitle = title?.lowercased() else { return }

        guard lowerAnswer.utf16.count >= 3 else {
            showErrorMessage(
                title: "Word too short",
                message: "Words must be at least three letters long."
            )
            return
        }

        guard lowerAnswer != currentTitle else {
            showErrorMessage(
                title: "Same as start word",
                message: "You can't just use the starting word!"
            )
            return
        }

        guard isPossible(word: lowerAnswer) else {
            showErrorMessage(
                title: "Word not possible",
                message: "You can't spell that word from \(currentTitle)."
            )
            return
        }

        guard isOriginal(word: lowerAnswer) else {
            showErrorMessage(
                title: "Word used already",
                message: "Be more original!"
            )
            return
        }

        guard isReal(word: lowerAnswer) else {
            showErrorMessage(
                title: "Word not recognised",
                message: "You can't just make them up, you know!"
            )
            return
        }

        usedWords.insert(lowerAnswer, at: 0)
        let indexPath = IndexPath(row: 0, section: 0)
        tableView.insertRows(at: [indexPath], with: .automatic)
    }

    func showErrorMessage(title errorTitle: String, message errorMessage: String) {
        let ac = UIAlertController(title: errorTitle, message: errorMessage, preferredStyle: .alert)
        ac.addAction(UIAlertAction(title: "OK", style: .default))
        present(ac, animated: true)
    }
    
    func isPossible(word: String) -> Bool {
        guard var tempWord = title?.lowercased() else { return false }

        for letter in word {
            if let position = tempWord.firstIndex(of: letter) {
                tempWord.remove(at: position)
            } else {
                return false
            }
        }

        return true
    }

    func isOriginal(word: String) -> Bool {
        return !usedWords.contains(word)
    }

    func isReal(word: String) -> Bool {
        let checker = UITextChecker()
        let range = NSRange(location: 0, length: word.utf16.count)
        let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")

        return misspelledRange.location == NSNotFound
    }


}

