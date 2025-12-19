//
//  ExpenseTableViewCell.swift
//  ExpenseTracker
//
//  Created by Mac on 03/11/25.
//

import UIKit

class ExpenseTableViewCell: UITableViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var amountLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
    @IBOutlet weak var updateBtn: UIButton!
    @IBOutlet weak var deleteBtn: UIButton!
    
    var onDeleteTapped : (() -> Void)?
    var onUpdateTapped : (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func updateBtnTapped(_ sender: UIButton) {
        onUpdateTapped?()
    }
    
    @IBAction func deleteBtnTapped(_ sender: UIButton) {
        onDeleteTapped?()
    }
}
