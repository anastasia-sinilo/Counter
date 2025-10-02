//
//  ViewController.swift
//  Counter
//
//  Created by Анастасия Синило on 01.10.2025.
//

import UIKit

class ViewController: UIViewController {

    private var startValue: Int = 0
    
    private var dateStyle: DateFormatter {
        let format = DateFormatter()
        format.dateFormat = "dd.MM.yyyy, hh:mm:ss"
        return format
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        changeHistory.text = "История изменений: \n"
    }
    
    @IBOutlet weak var counterValue: UILabel!
    
    @IBAction func minusButton(_ sender: UIButton) {
        if startValue > 0 {
            startValue -= 1
            counterValue.text = "Значение счетчика: \(startValue)"
            let currentDate = dateStyle.string(from: Date())
            changeHistory.text += "[\(currentDate)]: значение изменено на -1 \n"
        } else {
            let currentDate = dateStyle.string(from: Date())
            changeHistory.text += "[\(currentDate)]: попытка уменьшить значение счетчика ниже 0 \n"
        }
    }
    
    @IBAction func plusButton(_ sender: UIButton) {
        startValue += 1
        counterValue.text = "Значение счетчика: \(startValue)"
        let currentDate = dateStyle.string(from: Date())
        changeHistory.text += "[\(currentDate)]: значение изменено на +1 \n"
    }
    
    @IBAction func resetButton(_ sender: UIButton) {
        startValue = 0
        counterValue.text = "Значение счетчика: \(startValue)"
        let currentDate = dateStyle.string(from: Date())
        changeHistory.text += "[\(currentDate)]: значение сброшено \n"
    }
    
    @IBOutlet weak var changeHistory: UITextView!
}

