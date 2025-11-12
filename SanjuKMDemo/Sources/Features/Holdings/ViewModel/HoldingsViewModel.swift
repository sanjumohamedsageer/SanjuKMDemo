//
//  HoldingsViewModel.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//
import Foundation

final class HoldingsViewModel {
    private let network: NetworkClient
    var holdings: [Holding] = []
    var onUpdate: (() -> Void)?
    var onError: ((String) -> Void)?
    
    init(network: NetworkClient = NetworkClient()) {
        self.network = network
    }
    
    func fetchHoldings() {
        network.request(APIEndpoint.holdingsList.url) { [weak self] (result: Result<HoldingsResponse, NetworkError>) in
            DispatchQueue.main.async {
                switch result {
                case .success(let resp):
                    self?.holdings = resp.data.userHolding
                    self?.onUpdate?()
                case .failure(let error):
                    print("Network failed with error:", error)
                    if let fallback = self?.loadFallback() {
                        self?.holdings = fallback.data.userHolding
                        self?.onUpdate?()
                    } else {
                        self?.onError?("Failed to load holdings")
                    }
                }
            }
        }
    }
    
    private func loadFallback() -> HoldingsResponse? {
        guard let url = Bundle.main.url(forResource: "holdings_fallback", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return nil }
        return try? JSONDecoder().decode(HoldingsResponse.self, from: data)
    }
    
    var currentValue: Double {
        holdings.reduce(0) { $0 + ($1.ltp * $1.quantity) }
    }
    
    var totalInvestment: Double {
        holdings.reduce(0) { $0 + ($1.avgPrice * $1.quantity) }
    }
    
    var totalPNL: Double {
        currentValue - totalInvestment
    }
    
    var todaysPNL: Double {
        holdings.reduce(0) { $0 + (($1.close - $1.ltp) * $1.quantity) }
    }
    
    func formattedCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale.current
        return formatter.string(from: NSNumber(value: value)) ?? String(format: "%.2f", value)
    }
}

