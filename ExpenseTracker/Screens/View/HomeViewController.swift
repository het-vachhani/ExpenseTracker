//
//  HomeViewController.swift
//  ExpenseTracker
//
//  Created by Mac on 03/11/25.
//

import UIKit

class HomeViewController: UIViewController {

    @IBOutlet weak var preBtn: UIButton!
    @IBOutlet weak var nxtBtn: UIButton!
    @IBOutlet weak var monthLbl: UILabel!
    @IBOutlet weak var totalLbl: UILabel!
    @IBOutlet weak var expenseTableView: UITableView!
    @IBOutlet weak var addExpBtn: UIButton!
    
    var monthlyExp = MonthlyViewModel()
    var selectedMonth = Date()
    let formatter = DateFormatter()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        formatter.dateFormat = "MMMM yyyy"
        initiateTable()
        registerCell()
        loadExpenses()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadExpenses()
    }
    
    func initiateTable(){
        expenseTableView.dataSource = self
        expenseTableView.delegate = self
    }
    
    func registerCell(){
        let uiNib = UINib(nibName: "ExpenseTableViewCell", bundle: nil)
        expenseTableView.register(uiNib, forCellReuseIdentifier: "ExpenseTableViewCell")
    }
    
    func loadExpenses(){
        monthlyExp.fetchDetails(formonth: selectedMonth)
        monthLbl.text = formatter.string(from: selectedMonth)
        totalLbl.text = "\(monthlyExp.totalamount)"
        expenseTableView.reloadData()
    }
    
    @IBAction func preBtnTapped(_ sender: Any) {
        selectedMonth = Calendar.current.date(byAdding: .month, value: -1, to: selectedMonth)!
        loadExpenses()
    }
    
    @IBAction func nxtBtnTapped(_ sender: UIButton) {
        selectedMonth = Calendar.current.date(byAdding: .month, value: 1, to: selectedMonth)!
        loadExpenses()
    }
    
    @IBAction func addExpBtnTapped(_ sender: UIButton) {
        let addvc = self.storyboard?.instantiateViewController(withIdentifier: "AddExpenseViewController") as! AddExpenseViewController
        
        self.navigationController?.pushViewController(addvc, animated: true)
    }
}

extension HomeViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return monthlyExp.expenses.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = expenseTableView.dequeueReusableCell(withIdentifier: "ExpenseTableViewCell", for: indexPath) as! ExpenseTableViewCell
        
        let exp = monthlyExp.expenses[indexPath.row]
        
        guard let date = exp.date else {
            cell.dateLbl.text = "-"
            return cell
        }
        
        let df = DateFormatter()
        df.dateFormat = "dd MMM yyyy"
        
        cell.titleLbl.text = exp.title
        cell.amountLbl.text = "\(exp.amount)"
        cell.dateLbl.text = df.string(from: date)
        
        cell.onDeleteTapped = {
            CoreDataManager.shared.deleteExpense(expense: exp)
            self.loadExpenses()
        }
        
        cell.onUpdateTapped = {
            let updateVC = self.storyboard?.instantiateViewController(withIdentifier: "AddExpenseViewController") as! AddExpenseViewController
            updateVC.existingExpense = exp
            updateVC.isEditingExpense = true
            self.navigationController?.pushViewController(updateVC, animated: true)
        }

        return cell
    }
}

extension HomeViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100.0
    }
}
