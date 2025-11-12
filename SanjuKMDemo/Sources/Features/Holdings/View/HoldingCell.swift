//
//  HoldingCell.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//

import UIKit

final class HoldingCell: UITableViewCell {
    static let identifier = "HoldingCell"
    private let container = UIView()
    private let symbolLabel = UILabel()
    private let qtyLabel = UILabel()
    private let ltpTitleLabel = UILabel()
    private let ltpValueLabel = UILabel()
    private let pnlTitleLabel = UILabel()
    private let pnlValueLabel = UILabel()
    private let separator = UIView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        backgroundColor = .systemBackground
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    private func setupViews() {
        contentView.addSubview(container)
        container.translatesAutoresizingMaskIntoConstraints = false
        
        symbolLabel.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        symbolLabel.textColor = .label
        symbolLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        symbolLabel.numberOfLines = 1
        
        qtyLabel.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        qtyLabel.textColor = .secondaryLabel
        
        ltpTitleLabel.font = UIFont.systemFont(ofSize: 11, weight: .regular)
        ltpTitleLabel.textColor = .secondaryLabel
        ltpTitleLabel.text = "LTP:"
        
        ltpValueLabel.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        ltpValueLabel.textColor = .label
        ltpValueLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        pnlTitleLabel.font = UIFont.systemFont(ofSize: 11, weight: .regular)
        pnlTitleLabel.textColor = .secondaryLabel
        pnlTitleLabel.text = "P&L:"
        
        pnlValueLabel.font = UIFont.systemFont(ofSize: 15, weight: .semibold)
        pnlValueLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        separator.backgroundColor = UIColor.systemGray4
        
        [symbolLabel, qtyLabel, ltpTitleLabel, ltpValueLabel, pnlTitleLabel, pnlValueLabel, separator].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            container.addSubview($0)
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            container.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            container.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            container.topAnchor.constraint(equalTo: contentView.topAnchor),
            container.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            symbolLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            symbolLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 12),
            
            qtyLabel.leadingAnchor.constraint(equalTo: symbolLabel.leadingAnchor),
            qtyLabel.topAnchor.constraint(equalTo: symbolLabel.bottomAnchor, constant: 6),
            qtyLabel.bottomAnchor.constraint(lessThanOrEqualTo: separator.topAnchor, constant: -12),
            
            ltpValueLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            ltpValueLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 12),
            
            ltpTitleLabel.trailingAnchor.constraint(equalTo: ltpValueLabel.leadingAnchor, constant: -6),
            ltpTitleLabel.centerYAnchor.constraint(equalTo: ltpValueLabel.centerYAnchor),
            
            pnlValueLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            pnlValueLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            
            pnlTitleLabel.trailingAnchor.constraint(equalTo: pnlValueLabel.leadingAnchor, constant: -6),
            pnlTitleLabel.centerYAnchor.constraint(equalTo: pnlValueLabel.centerYAnchor),
            
            separator.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            separator.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            separator.heightAnchor.constraint(equalToConstant: 1 / UIScreen.main.scale),
            separator.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])
    }
    
    func configure(with holding: Holding, viewModel: HoldingsViewModel) {
        symbolLabel.text = holding.symbol
        qtyLabel.text = "NET QTY: \(Int(holding.quantity))"
        let ltpText = viewModel.formattedCurrency(holding.ltp)
        ltpValueLabel.text = ltpText
        let pnlValue = (holding.ltp - holding.avgPrice) * holding.quantity
        pnlValueLabel.text = viewModel.formattedCurrency(pnlValue)
        pnlValueLabel.textColor = pnlValue >= 0 ? UIColor.systemGreen : UIColor.systemRed
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        symbolLabel.text = nil
        qtyLabel.text = nil
        ltpValueLabel.text = nil
        pnlValueLabel.text = nil
    }
}

