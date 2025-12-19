//
//  CoreDataManager.swift
//  ExpenseTracker
//
//  Created by Mac on 03/11/25.
//

import UIKit
import Foundation
import CoreData

final class CoreDataManager{
    static let shared = CoreDataManager()
    
    private init () {}
    
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    func addExpense(model : ExpenseModel){
        let expenses = Expenses(context: context)
        expenses.id = model.id
        expenses.title = model.title
        expenses.amount = model.amount
        expenses.date = model.date
        
        try! context.save()
    }
    
    func fetchExpense(forMonth monthDate : Date) -> [Expenses]{
        let calender = Calendar.current
        let startOfMonth = calender.date(from: calender.dateComponents([.month, .year], from: monthDate))!
        let nextMonth = calender.date(byAdding: .month, value: 1, to: startOfMonth)!
        
        let fetch = Expenses.fetchRequest()
        fetch.predicate = NSPredicate(format: "date >= %@ AND date < %@", startOfMonth as NSDate, nextMonth as NSDate)
        fetch.sortDescriptors = [NSSortDescriptor(key: "date", ascending: true)]
        
        return try! context.fetch(fetch)
    }
    
    func updateExpense(_ expense: Expenses, with model: ExpenseModel) {
        expense.title = model.title
        expense.amount = model.amount
        expense.date = model.date
        try! context.save()
    }
    
    func deleteExpense(expense : Expenses){
        context.delete(expense)
        try! context.save()
    }
}
