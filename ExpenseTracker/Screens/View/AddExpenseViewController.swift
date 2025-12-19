//
//  AddExpenseViewController.swift
//  ExpenseTracker
//
//  Created by Mac on 04/11/25.
//

import UIKit

class AddExpenseViewController: UIViewController {

    @IBOutlet weak var titleTxtFeild: UITextField!
    @IBOutlet weak var amountTxtFeild: UITextField!
    @IBOutlet weak var dateSelector: UIDatePicker!
    @IBOutlet weak var saveBtn: UIButton!
    
    let viewModel = AddExpenseViewModel()
    
    var existingExpense: Expenses?
    var isEditingExpense = false

    override func viewDidLoad() {
        super.viewDidLoad()

        docDir()
        setupForEditing()
    }
    
    func docDir(){
        let documentDir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        print("docDir: \(documentDir)")
    }
    
    func setupForEditing() {
        if isEditingExpense {
            titleTxtFeild.text = existingExpense!.title
            amountTxtFeild.text = "\(existingExpense!.amount)"
            dateSelector.date = existingExpense!.date!
            saveBtn.setTitle("Update Expense", for: .normal)
        }
    }
    
    @IBAction func saveBtnTapped(_ sender: UIButton) {
    if isEditingExpense {
            updateExpense()
        } else {
            saveExpMdl()
        }
    }
    
    func saveExpMdl(){
        let title = titleTxtFeild.text!
        let amount = Double(amountTxtFeild.text!)!
        let date = dateSelector.date
                
        let newExpense = ExpenseModel(id: UUID(), title: title, amount: amount, date: date)
                
        viewModel.saveExpense(model: newExpense)
        
        self.navigationController?.popViewController(animated: true)
    }
    
    func updateExpense(){
        let updatedModel = ExpenseModel(
            id: existingExpense!.id!,
            title: titleTxtFeild.text!,
            amount: Double(amountTxtFeild.text!)!,
            date: dateSelector.date
        )
        CoreDataManager.shared.updateExpense(existingExpense!, with: updatedModel)
    }
}
