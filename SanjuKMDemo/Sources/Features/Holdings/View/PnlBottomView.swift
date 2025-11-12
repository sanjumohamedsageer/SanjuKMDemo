//
//  PnlBottomView.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//


import UIKit

final class PnlBottomView: UIView {
    
    private let container = UIView()
    private let divider = UIView()
    private let collapsedStack = UIStackView()
    private let expandedStack = UIStackView()
    private let chevron = UIButton(type: .system)
    
    private let currentTitle = UILabel()
    private let currentValue = UILabel()
    private let investTitle = UILabel()
    private let investValue = UILabel()
    private let todayTitle = UILabel()
    private let todayValue = UILabel()
    private let totalTitle = UILabel()
    private let totalValue = UILabel()
    private let totalPercent = UILabel()
    
    var isExpanded = false
    private var heightConstraint: NSLayoutConstraint?
    
    private let collapsedHeight: CGFloat = 65
    private let expandedHeight: CGFloat = 210
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
        setupExpandedView()
        setupCollapsedView()
        collapse(animated: false)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    private func setupView() {
        backgroundColor = .clear
        container.translatesAutoresizingMaskIntoConstraints = false
        container.backgroundColor = .secondarySystemBackground
        container.layer.cornerRadius = 16
        container.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        addSubview(container)
        
        NSLayoutConstraint.activate([
            container.leadingAnchor.constraint(equalTo: leadingAnchor),
            container.trailingAnchor.constraint(equalTo: trailingAnchor),
            container.bottomAnchor.constraint(equalTo: bottomAnchor),
            container.topAnchor.constraint(equalTo: topAnchor)
        ])
        
        divider.backgroundColor = .systemGray4
        divider.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(divider)
        NSLayoutConstraint.activate([
            divider.topAnchor.constraint(equalTo: container.topAnchor),
            divider.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            divider.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            divider.heightAnchor.constraint(equalToConstant: 0.5)
        ])
    }
    
    private func setupCollapsedView() {
        collapsedStack.axis = .horizontal
        collapsedStack.alignment = .center
        collapsedStack.spacing = 8
        collapsedStack.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(collapsedStack)
        
        let title = UILabel()
        title.text = "Profit & Loss*"
        title.font = .systemFont(ofSize: 16, weight: .medium)
        title.textColor = .label
        
        totalValue.font = .systemFont(ofSize: 16, weight: .semibold)
        totalPercent.font = .systemFont(ofSize: 14)
        totalPercent.textColor = .secondaryLabel
        
        chevron.setTitle("^", for: .normal)
        chevron.titleLabel?.font = .systemFont(ofSize: 18, weight: .bold)
        chevron.addTarget(self, action: #selector(toggle), for: .touchUpInside)
        
        collapsedStack.addArrangedSubview(title)
        collapsedStack.addArrangedSubview(UIView())
        collapsedStack.addArrangedSubview(totalPercent)
        collapsedStack.addArrangedSubview(totalValue)
        collapsedStack.addArrangedSubview(chevron)
        
        NSLayoutConstraint.activate([
            collapsedStack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            collapsedStack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            collapsedStack.bottomAnchor.constraint(equalTo: container.safeAreaLayoutGuide.bottomAnchor, constant: -8)
        ])
        
        collapsedStack.setContentCompressionResistancePriority(.defaultLow, for: .vertical)
        collapsedStack.setContentHuggingPriority(.required, for: .vertical)
    }
    
    private func setupExpandedView() {
        expandedStack.axis = .vertical
        expandedStack.alignment = .fill
        expandedStack.distribution = .fillProportionally
        expandedStack.spacing = 8
        expandedStack.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(expandedStack)
        
        [currentTitle, investTitle, todayTitle, totalTitle].forEach {
            $0.font = .systemFont(ofSize: 14)
            $0.textColor = .secondaryLabel
        }
        
        [currentValue, investValue, todayValue, totalValue].forEach {
            $0.font = .systemFont(ofSize: 16, weight: .semibold)
            $0.textAlignment = .right
        }
        
        currentTitle.text = "Current value*"
        investTitle.text = "Total investment*"
        todayTitle.text = "Today's Profit & Loss*"
        totalTitle.text = "Profit & Loss*"
        
        expandedStack.addArrangedSubview(makeRow(left: currentTitle, right: currentValue))
        expandedStack.addArrangedSubview(makeRow(left: investTitle, right: investValue))
        expandedStack.addArrangedSubview(makeRow(left: todayTitle, right: todayValue))
        expandedStack.addArrangedSubview(makeRow(left: totalTitle, right: totalValue))
        
        NSLayoutConstraint.activate([
            expandedStack.topAnchor.constraint(equalTo: divider.bottomAnchor, constant: 12),
            expandedStack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            expandedStack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16)
        ])
        
        expandedStack.setContentCompressionResistancePriority(.defaultLow, for: .vertical)
        expandedStack.setContentHuggingPriority(.defaultLow, for: .vertical)
    }
    
    private func makeRow(left: UILabel, right: UILabel) -> UIStackView {
        let h = UIStackView(arrangedSubviews: [left, right])
        h.axis = .horizontal
        h.alignment = .center
        h.distribution = .fillProportionally
        return h
    }
    
    func configure(viewModel: HoldingsViewModel) {
        currentValue.text = viewModel.formattedCurrency(viewModel.currentValue)
        investValue.text = viewModel.formattedCurrency(viewModel.totalInvestment)
        
        let todayPNL = viewModel.todaysPNL
        todayValue.text = viewModel.formattedCurrency(todayPNL)
        todayValue.textColor = todayPNL >= 0 ? .systemGreen : .systemRed
        
        let totalPNL = viewModel.totalPNL
        totalValue.text = viewModel.formattedCurrency(totalPNL)
        totalValue.textColor = totalPNL >= 0 ? .systemGreen : .systemRed
        
        let percent = (viewModel.totalInvestment == 0) ? 0 : (totalPNL / viewModel.totalInvestment) * 100
        totalPercent.text = String(format: "(%.2f%%)", percent)
        totalPercent.textColor = .secondaryLabel
    }
    
    @objc private func toggle() {
        setExpanded(!isExpanded, animated: true)
    }
    
    func setExpanded(_ expanded: Bool, animated: Bool) {
        isExpanded = expanded
        expandedStack.isHidden = !expanded
        chevron.setTitle(expanded ? "v" : "^", for: .normal)
        let targetHeight = (expanded ? expandedHeight : collapsedHeight) + safeAreaInsets.bottom
        animateHeight(to: targetHeight, animated: animated)
    }
    
    private func collapse(animated: Bool) {
        setExpanded(false, animated: animated)
    }
    
    private func animateHeight(to height: CGFloat, animated: Bool) {
        guard let superview = superview else { return }
        
        if heightConstraint == nil {
            heightConstraint = superview.constraints.first {
                ($0.firstItem as? UIView) == self && $0.firstAttribute == .height
            }
        }
        
        heightConstraint?.constant = height
        
        let updates = { superview.layoutIfNeeded() }
        animated
        ? UIView.animate(withDuration: 0.3, delay: 0, options: [.curveEaseInOut], animations: updates)
        : updates()
    }
}
