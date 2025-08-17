//
//  ViewController.swift
//  p2-dicee
//
//  Created by Angela Yu on 11/06/2019.
//  Copyright © 2019 London App Brewery. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var dice1: UIImageView!
    @IBOutlet weak var dice2: UIImageView!
    
    @IBOutlet weak var rollButton: UIButton!
    
    let numberMap : [Int:String] = [1:"One",2:"Two",3:"Three",4:"Four",5:"Five",6:"Six"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func roll(_ sender: Any) {
        
        dice1.image = UIImage(named: "Dice\(numberMap[Int.random(in: 1...6)]!)")
        dice2.image = UIImage(named: "Dice\(numberMap[Int.random(in: 1...6)]!)")
        
    }
    
}

