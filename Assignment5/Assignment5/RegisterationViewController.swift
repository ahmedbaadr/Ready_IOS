//
//  RegisterationViewController.swift
//  Assignment5
//
//  Created by ahmed badr on 14/12/2025.
//

import UIKit

class RegisterationViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
    }
    
    @IBAction func backButton(_ sender: Any) {
        print("Back button tapped")
        navigationController?.popViewController(animated: true)
    }
}
