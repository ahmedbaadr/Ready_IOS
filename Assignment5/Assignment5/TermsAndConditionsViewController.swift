//
//  TermsAndConditionsViewController.swift
//  Assignment5
//
//  Created by ahmed badr on 14/12/2025.
//

import UIKit

class TermsAndConditionsViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
    }
    @IBAction func backButton(_ sender: Any) {
        print("Back button tapped")
        navigationController?.popViewController(animated: true)
    }
    @IBAction func declineButton(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    @IBAction func acceptButton(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "RegisterationViewController"
        ) as! RegisterationViewController
        
        navigationController?.pushViewController(vc, animated: true)
    }
}
