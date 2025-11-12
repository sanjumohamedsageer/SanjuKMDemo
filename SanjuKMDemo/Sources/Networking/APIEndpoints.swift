//
//  APIEndpoints.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 11/11/25.
//

import Foundation

enum APIEndpoint {
    static let baseURL = URL(string: "https://35dee773a9ec441e9f38d5fc249406ce.api.mockbin.io/")!
    
    case holdingsList
    
    var url: URL {
        switch self {
        case .holdingsList:
            return APIEndpoint.baseURL.appendingPathComponent("holdings")
        }
    }
}

