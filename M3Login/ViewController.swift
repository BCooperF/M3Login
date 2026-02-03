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
		let id = idTextField.text!
		let pw = pwTextField.text!
		
		//id=cooper pw=1234
		guard !id.isEmpty && pw.isEmpty else{
			resultLabel.text = "Input ID or Password"
			return
		}
	
		resultLabel.text = (id == "cooper" && pw == "1234") ? "Login Success!" : "Wrong"
	}
	
	override func viewDidLoad() {
		super.viewDidLoad()
		// Do any additional setup after loading the view.
	}
}
