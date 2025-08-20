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
    
    @IBOutlet weak var d8: UIImageView!
    @IBOutlet weak var r8: UILabel!
    
    @IBOutlet weak var d4: UIImageView!
    @IBOutlet weak var r4: UILabel!
    
    @IBOutlet weak var d12: UIImageView!
    @IBOutlet weak var r12: UILabel!
    
    
    let images = [
        UIImage(named: "DiceOne")!,
        UIImage(named: "DiceTwo")!,
        UIImage(named: "DiceThree")!,
        UIImage(named: "DiceFour")!,
        UIImage(named: "DiceFive")!,
        UIImage(named: "DiceSix")!,
        UIImage(named: "DiceSeven")!,
        UIImage(named: "DiceEight")!,
        UIImage(named: "DiceNine")!,
        UIImage(named: "DiceTen")!,
        UIImage(named: "DiceEleven")!,
        UIImage(named: "DiceTwelve")!,
        UIImage(named: "DiceThirteen")!,
        UIImage(named: "DiceFourteen")!,
        UIImage(named: "DiceFifteen")!,
        UIImage(named: "DiceSixteen")!,
        UIImage(named: "DiceSeventeen")!,
        UIImage(named: "DiceEighteen")!,
        UIImage(named: "DiceNineteen")!,
        UIImage(named: "DiceTwenty")!
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func roll6(_ sender: Any) {
        let result = Int.random(in: 1...6)
        r6.text = "\(result)"
        d6.image = images[result-1]
    }
    
    @IBAction func roll66(_ sender: Any) {
        let tens = Int.random(in: 1...6)
        let ones = Int.random(in: 1...6)
        r66.text = "\(tens)\(ones)"
        dice1.image = images[tens-1]
        dice2.image = images[ones-1]
    }
    
    @IBAction func roll10(_ sender: Any) {
        let result = Int.random(in: 1...10)
        r10.text = "\(result)"
        d10.image = images[result-1]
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
        dTens.image = images[tens-1]
        dOnes.image = images[ones-1]
    }
    
    @IBAction func roll20(_ sender: Any) {
        let result = Int.random(in: 1...20)
        r20.text = "\(result)"
        d20.image = images[result-1]
    }
    
    @IBAction func roll8(_ sender: Any) {
        let result = Int.random(in: 1...8)
        r8.text = "\(result)"
        d8.image = images[result-1]
    }
    
    @IBAction func roll4(_ sender: Any) {
        let result = Int.random(in: 1...4)
        r4.text = "\(result)"
        d4.image = images[result-1]
    }
    
    @IBAction func roll12(_ sender: Any) {
        let result = Int.random(in: 1...12)
        r12.text = "\(result)"
        d12.image = images[result-1]
    }
}

