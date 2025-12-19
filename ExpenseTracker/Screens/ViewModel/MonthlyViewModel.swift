//
//  MonthlyViewModel.swift
//  ExpenseTracker
//
//  Created by Mac on 03/11/25.
//

import Foundation

final class MonthlyViewModel{
    var expenses : [Expenses] = []
    var totalamount : Double = 0.0
    
    func fetchDetails(formonth date : Date){
        expenses = CoreDataManager.shared.fetchExpense(forMonth: date)
        
        totalamount = 0
        for exp in expenses{
            totalamount += exp.amount
        }
    }
}
