//
//  ViewController.swift
//  MyCalculatorUIKit
//
//  Created by Priyanka Gaikwad on 16/08/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var displayLabel: UILabel!
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    var currentInput: String = ""
    var firstOperand: Double?
    var currentOperator: String?

    let basicButtons = [
        "AC","+/-", "%","÷",
        "7", "8", "9", "×",
        "4", "5", "6", "-",
        "1", "2", "3", "+",
        "0", "." , "="
    ]

    let scientificButtons: [String] = [
        "(", ")", "mc", "m+", "m−", "mr", "AC", "+/−", "%", "÷",
        "2ⁿᵈ", "x²", "x³", "xʸ", "eˣ", "10ˣ", "7", "8", "9", "×",
        "1/x", "²√x", "³√x", "ʸ√x", "ln", "log₁₀", "4", "5", "6", "-",
        "x!", "sin", "cos", "tan", "e", "EE", "1", "2", "3", "+",
        "Rad", "sinh", "cosh", "tanh", "π", "Rand", "0", ".", "="
    ]

    var currentButtons: [String] {
        return UIDevice.current.orientation.isLandscape ? scientificButtons : basicButtons
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupCollectionView()
        displayLabel.text = "0"
    }

    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        collectionView.collectionViewLayout.invalidateLayout()
        collectionView.reloadData()
    }

    func setupCollectionView() {
        collectionView.delegate = self
        collectionView.dataSource = self

        let nib = UINib(nibName: "CalculatorButtonCollectionViewCell", bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: "CalculatorButtonCell")
    }
    
    func calculateValue(value:String) {
        switch value {
        case "AC":
            currentInput = ""
            firstOperand = nil
            currentOperator = nil
            displayLabel.text = "0"

        case "=":
            if let op = currentOperator, let first = firstOperand, let second = Double(currentInput) {
                var result: Double = 0
                switch op {
                case "+": result = first + second
                case "-": result = first - second
                case "×": result = first * second
                case "÷": result = second != 0 ? first / second : 0
                default: break
                }
                displayLabel.text = "\(result)"
                currentInput = "\(result)"
                currentOperator = nil
                firstOperand = nil
            }

        case "+", "-", "×", "÷":
            if let num = Double(currentInput) {
                firstOperand = num
                currentOperator = value
                currentInput = ""
            }

        default:
            currentInput += value
            displayLabel.text = currentInput
        }
    }

    func handleInput(_ value: String) {
        let functionalKeys: Set<String> = ["+", "-", "×", "÷", "=", ".", "AC", "+/−", "%"]
        let numericKeys: Set<String> = Set((0...9).map { "\($0)" })

        if numericKeys.contains(value) || functionalKeys.contains(value) {
            calculateValue(value: value)
        } else {
            return
        }
        
    }
}

// MARK: - CollectionView

extension ViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return currentButtons.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CalculatorButtonCell", for: indexPath) as? CalculatorButtonCollectionViewCell
        else { return UICollectionViewCell()}
        cell.configure(with: currentButtons[indexPath.row])
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let value = currentButtons[indexPath.row]
        handleInput(value)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let isLandscape = UIDevice.current.orientation.isLandscape
           let buttonsPerRow: CGFloat = isLandscape ? 10 : 4

           let totalWidth = collectionView.bounds.width
           let cellWidth = floor(totalWidth / buttonsPerRow)
           
           let title = currentButtons[indexPath.item]
           
           if title == "0" {
               return CGSize(width: isLandscape ? cellWidth * 2 : cellWidth * 2 + 2, height: cellWidth)
           }
           
           return CGSize(width: cellWidth, height: cellWidth)
    }
}

