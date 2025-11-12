//
//  HoldingsViewController.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//

import UIKit

final class HoldingsViewController: UIViewController {
    
    private let viewModel: HoldingsViewModel
    private let headerView = UIView()
    private let headerIcon = UIImageView(image: UIImage(systemName: "person.circle"))
    private let headerTitle = UILabel()
    private let sortButton = UIButton(type: .system)
    private let searchButton = UIButton(type: .system)
    private let segmentControl = UISegmentedControl(items: ["POSITIONS", "HOLDINGS"])
    private let tableView = UITableView(frame: .zero, style: .plain)
    private let bottomPnlView = PnlBottomView()
    private var bottomViewHeightConstraint: NSLayoutConstraint!
    
    init(viewModel: HoldingsViewModel = HoldingsViewModel()) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        navigationController?.setNavigationBarHidden(true, animated: false)
        setupHeader()
        setupSegmentControl()
        setupTable()
        setupBottomPnlView()
        bindViewModel()
        viewModel.fetchHoldings()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let visibleBottomHeight = bottomViewHeightConstraint.constant
        tableView.contentInset.bottom = visibleBottomHeight
        tableView.scrollIndicatorInsets.bottom = visibleBottomHeight
    }
    
    
    private func setupHeader() {
        headerView.backgroundColor = UIColor(red: 0.07, green: 0.19, blue: 0.42, alpha: 1.0)
        headerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(headerView)
        
        headerIcon.tintColor = .white
        headerIcon.contentMode = .scaleAspectFit
        headerIcon.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(headerIcon)
        
        headerTitle.text = "Portfolio"
        headerTitle.textColor = .white
        headerTitle.font = .systemFont(ofSize: 20, weight: .semibold)
        headerTitle.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(headerTitle)
        
        sortButton.setImage(UIImage(systemName: "arrow.up.arrow.down"), for: .normal)
        searchButton.setImage(UIImage(systemName: "magnifyingglass"), for: .normal)
        [sortButton, searchButton].forEach {
            $0.tintColor = .white
            $0.translatesAutoresizingMaskIntoConstraints = false
            headerView.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 88),
            
            headerIcon.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16),
            headerIcon.centerYAnchor.constraint(equalTo: headerView.bottomAnchor, constant: -28),
            headerIcon.widthAnchor.constraint(equalToConstant: 22),
            headerIcon.heightAnchor.constraint(equalToConstant: 22),
            
            headerTitle.leadingAnchor.constraint(equalTo: headerIcon.trailingAnchor, constant: 8),
            headerTitle.centerYAnchor.constraint(equalTo: headerIcon.centerYAnchor),
            
            searchButton.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -16),
            searchButton.centerYAnchor.constraint(equalTo: headerIcon.centerYAnchor),
            
            sortButton.trailingAnchor.constraint(equalTo: searchButton.leadingAnchor, constant: -16),
            sortButton.centerYAnchor.constraint(equalTo: headerIcon.centerYAnchor)
        ])
    }
    
    private func setupSegmentControl() {
        segmentControl.selectedSegmentIndex = 1
        segmentControl.backgroundColor = .systemBackground
        segmentControl.selectedSegmentTintColor = .systemBackground
        let font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        segmentControl.setTitleTextAttributes([.font: font, .foregroundColor: UIColor.systemGray], for: .normal)
        segmentControl.setTitleTextAttributes([.font: font, .foregroundColor: UIColor.label], for: .selected)
        segmentControl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(segmentControl)
        
        NSLayoutConstraint.activate([
            segmentControl.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 4),
            segmentControl.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            segmentControl.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            segmentControl.heightAnchor.constraint(equalToConstant: 30)
        ])
        
        let underline = UIView()
        underline.backgroundColor = UIColor.systemGray4
        underline.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(underline)
        NSLayoutConstraint.activate([
            underline.topAnchor.constraint(equalTo: segmentControl.bottomAnchor, constant: 6),
            underline.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            underline.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            underline.heightAnchor.constraint(equalToConstant: 0.5)
        ])
    }
    
    private func setupTable() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(HoldingCell.self, forCellReuseIdentifier: HoldingCell.identifier)
        tableView.dataSource = self
        tableView.separatorStyle = .none
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: segmentControl.bottomAnchor, constant: 8),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func setupBottomPnlView() {
        bottomPnlView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomPnlView)
        
        NSLayoutConstraint.activate([
            bottomPnlView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomPnlView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomPnlView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        bottomViewHeightConstraint = bottomPnlView.heightAnchor.constraint(equalToConstant: 72 + view.safeAreaInsets.bottom)
        bottomViewHeightConstraint.isActive = true
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(toggleBottom))
        bottomPnlView.addGestureRecognizer(tap)
    }
    
    @objc private func toggleBottom() {
        let willExpand = !bottomPnlView.isExpanded
        bottomPnlView.setExpanded(willExpand, animated: true)
        
        let safeBottom = view.safeAreaInsets.bottom
        bottomViewHeightConstraint.constant = willExpand ? 220 + safeBottom : 72 + safeBottom
        
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
            self.tableView.contentInset.bottom = self.bottomViewHeightConstraint.constant
            self.tableView.scrollIndicatorInsets.bottom = self.bottomViewHeightConstraint.constant
        }
    }
    
    private func bindViewModel() {
        viewModel.onUpdate = { [weak self] in
            guard let self = self else { return }
            self.tableView.reloadData()
            self.bottomPnlView.configure(viewModel: self.viewModel)
        }
        
        viewModel.onError = { [weak self] message in
            self?.showError(message)
        }
    }
    
    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension HoldingsViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.holdings.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: HoldingCell.identifier, for: indexPath) as? HoldingCell else {
            return UITableViewCell()
        }
        let holding = viewModel.holdings[indexPath.row]
        cell.configure(with: holding, viewModel: viewModel)
        return cell
    }
}

