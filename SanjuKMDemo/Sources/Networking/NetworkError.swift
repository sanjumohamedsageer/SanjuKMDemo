//
//  NetworkError.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//

import Foundation

enum NetworkError: Error {
    case invalidResponse
    case statusCode(Int)
    case decodingError(Error)
    case urlError(Error)
    case unknown
    
    var localizedDescription: String {
        switch self {
        case .invalidResponse: return "Invalid response"
        case .statusCode(let code): return "HTTP Error \(code)"
        case .decodingError(let e): return "Decoding error: \(e.localizedDescription)"
        case .urlError(let e): return "URL Error: \(e.localizedDescription)"
        case .unknown: return "Unknown error"
        }
    }
}

