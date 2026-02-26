//
//  ViewController.swift
//  M3Login
//
//  Created by Faesy, Bradley C. on 2/3/26.
//

import UIKit

class ViewController: UIViewController {

	
	@IBOutlet weak var pwTextField: UITextField!
	@IBOutlet weak var idTextField: UITextField!
	@IBOutlet weak var resultLabel: UILabel!
	
	@IBAction func loginButton(_ sender: Any) {
		guard let id = idTextField.text, !id.isEmpty else{
			showAlert(message: "Enter Username")
			return
		}
		guard let pw = pwTextField.text, !pw.isEmpty else{
			showAlert(message: "Enter Password")
			return
		}
		//id=cooper pw=1234
		resultLabel.text = (id == "cooper" && pw == "1234") ? "Login Success!" : "Wrong"
	}
	
	override func viewDidLoad() {
		super.viewDidLoad()
	}
	
	override func viewDidAppear(_ animated: Bool) {
		super.viewDidAppear(animated)
		idTextField.becomeFirstResponder()
	}
	
	func showAlert(message: String) {
		let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
		let okAction = UIAlertAction(title: "OK", style: .default, handler: nil)
		alert.addAction(okAction)
		present(alert, animated: true, completion: nil)
	}
}
