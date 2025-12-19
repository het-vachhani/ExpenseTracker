//
//  AddExpenseViewModel.swift
//  ExpenseTracker
//
//  Created by Mac on 03/11/25.
//

import Foundation
import UIKit

final class AddExpenseViewModel{
    
    func saveExpense(model : ExpenseModel){
        CoreDataManager.shared.addExpense(model: model)
    }
}
