//
//  MainTabBarController.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//

import UIKit

final class MainTabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabs()
        tabBar.isTranslucent = false
        tabBar.backgroundColor = .systemGray6
        tabBar.tintColor = UIColor(red: 0.0, green: 0.32, blue: 0.83, alpha: 1.0)
    }
    
    private func setupTabs() {
        let watchlistVC = makePlaceholderVC(title: "Watchlist", systemImage: "list.bullet")
        let ordersVC = makePlaceholderVC(title: "Orders", systemImage: "clock.arrow.circlepath")
        let portfolioVC = HoldingsViewController(viewModel: HoldingsViewModel())
        let fundsVC = makePlaceholderVC(title: "Funds", systemImage: "indianrupeesign.circle")
        let investVC = makePlaceholderVC(title: "Invest", systemImage: "bag.fill")
        
        let watchlistNav = UINavigationController(rootViewController: watchlistVC)
        let ordersNav = UINavigationController(rootViewController: ordersVC)
        let portfolioNav = UINavigationController(rootViewController: portfolioVC)
        let fundsNav = UINavigationController(rootViewController: fundsVC)
        let investNav = UINavigationController(rootViewController: investVC)
        
        watchlistNav.tabBarItem = UITabBarItem(title: "Watchlist", image: UIImage(systemName: "list.bullet"), tag: 0)
        ordersNav.tabBarItem = UITabBarItem(title: "Orders", image: UIImage(systemName: "clock.arrow.circlepath"), tag: 1)
        portfolioNav.tabBarItem = UITabBarItem(title: "Portfolio", image: UIImage(systemName: "briefcase.fill"), tag: 2)
        fundsNav.tabBarItem = UITabBarItem(title: "Funds", image: UIImage(systemName: "indianrupeesign.circle"), tag: 3)
        investNav.tabBarItem = UITabBarItem(title: "Invest", image: UIImage(systemName: "bag.fill"), tag: 4)
        
        viewControllers = [watchlistNav, ordersNav, portfolioNav, fundsNav, investNav]
        selectedIndex = 2
    }
    
    private func makePlaceholderVC(title: String, systemImage: String) -> UIViewController {
        let vc = UIViewController()
        vc.view.backgroundColor = .systemBackground
        vc.title = title
        let label = UILabel()
        label.text = title
        label.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        vc.view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: vc.view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: vc.view.centerYAnchor)
        ])
        return vc
    }
}

