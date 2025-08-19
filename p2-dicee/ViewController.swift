//
//  ViewController.swift
//  p2-dicee
//
//  Created by Angela Yu on 11/06/2019.
//  Copyright © 2019 London App Brewery. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var d6: UIImageView!
    @IBOutlet weak var r6: UILabel!
    
    @IBOutlet weak var dice1: UIImageView!
    @IBOutlet weak var dice2: UIImageView!
    @IBOutlet weak var r66: UILabel!
    
    @IBOutlet weak var d10: UIImageView!
    @IBOutlet weak var r10: UILabel!
    
    @IBOutlet weak var dTens: UIImageView!
    @IBOutlet weak var dOnes: UIImageView!
    @IBOutlet weak var r100: UILabel!
    
    @IBOutlet weak var d20: UIImageView!
    @IBOutlet weak var r20: UILabel!
    
    let numberMap : [Int:String] = [
        1:"One",2:"Two",3:"Three",4:"Four",5:"Five",
        6:"Six",7:"Seven",8:"Eight",9:"Nine",10:"Ten",
        11:"Eleven",12:"Twelve",13:"Thirteen",14:"Fourteen",15:"Fifteen",
        16:"Sixteen",17:"Seventeen",18:"Eighteen",19:"Nineteen",20:"Twenty"
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func roll6(_ sender: Any) {
        let result = Int.random(in: 1...6)
        r6.text = "\(result)"
        d6.image = UIImage(named: "Dice\(numberMap[result]!)")
    }
    
    @IBAction func roll66(_ sender: Any) {
        let tens = Int.random(in: 1...6)
        let ones = Int.random(in: 1...6)
        r66.text = "\(tens)\(ones)"
        dice1.image = UIImage(named: "Dice\(numberMap[tens]!)")
        dice2.image = UIImage(named: "Dice\(numberMap[ones]!)")
    }
    
    @IBAction func roll10(_ sender: Any) {
        let result = Int.random(in: 1...10)
        r10.text = "\(result)"
        d10.image = UIImage(named: "Dice\(numberMap[result]!)")
    }
    
    @IBAction func roll100(_ sender: Any) {
        let tens = Int.random(in: 1...10)
        let ones = Int.random(in: 1...10)
        var result = 10*tens + ones
        if ones == 10 {
            result -= 10
        }
        if result > 100 {
            result -= 100
        }
        r100.text = "\(result)"
        dTens.image = UIImage(named: "Dice\(numberMap[tens]!)")
        dOnes.image = UIImage(named: "Dice\(numberMap[ones]!)")
    }
    
    @IBAction func roll20(_ sender: Any) {
        let result = Int.random(in: 1...20)
        r20.text = "\(result)"
        d20.image = UIImage(named: "Dice\(numberMap[result]!)")
    }
    
}

