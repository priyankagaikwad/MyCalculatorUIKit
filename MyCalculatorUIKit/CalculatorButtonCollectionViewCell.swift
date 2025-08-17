//
//  CalculatorButtonCollectionViewCell.swift
//  MyCalculatorUIKit
//
//  Created by Priyanka Gaikwad on 16/08/25.
//

import UIKit

class CalculatorButtonCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var calculatorbuttonLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .darkGray
        contentView.layer.borderWidth = 0.5
        contentView.layer.borderColor = UIColor.black.cgColor
        calculatorbuttonLabel.textAlignment = .center
        calculatorbuttonLabel.font = UIFont.systemFont(ofSize: 20)
        calculatorbuttonLabel.textColor = UIColor.black
    }

    func configure(with title: String) {
        calculatorbuttonLabel.textAlignment = (title == "0" ? .left : .center)
        calculatorbuttonLabel.text = title
        contentView.backgroundColor = isOperator(title) ? UIColor.orange : UIColor(white: 0.85, alpha: 1.0)
    }

    func isOperator(_ title: String) -> Bool {
        return ["+", "-", "×", "÷", "="].contains(title)
    }


}
