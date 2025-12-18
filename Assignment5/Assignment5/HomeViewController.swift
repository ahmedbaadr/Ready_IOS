//
//  ViewController.swift
//  Assignment5
//
//  Created by ahmed badr on 13/12/2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var passwordLabel: UILabel!
    @IBOutlet weak var mobileLabel: UILabel!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var mobileTextField: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
    }
    
    @IBAction func signUpButton(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "TermsAndConditions"
        ) as! TermsAndConditionsViewController
        
        navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func loginButton(_ sender: UIButton) {
       
        let mobile = mobileTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let password = passwordTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        
        if mobile.isEmpty {
            showAlert(message: "Please enter your mobile number.")
            return
        }
        
        if password.isEmpty {
            showAlert(message: "Please enter your password.")
            return
        }
       
        if password.count < 6 {
            showAlert(message: "Password must be at least 6 characters.")
            return
        }
        
    }
    
    @IBAction func forgetButton(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "MenueViewController"
        ) as! MenueViewController
        
        navigationController?.pushViewController(vc, animated: true)
    }
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Missing Information", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
}
