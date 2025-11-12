//
//  NetworkClient.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//
import Foundation

protocol NetworkSession {
    func dataTask(with request: URLRequest,
                  completionHandler: @escaping (Data?, URLResponse?, Error?) -> Void)
    -> URLSessionDataTask
}

extension URLSession: NetworkSession {}

final class NetworkClient {
    private let session: NetworkSession
    private let jsonDecoder: JSONDecoder
    
    init(session: NetworkSession = URLSession.shared,
         jsonDecoder: JSONDecoder = JSONDecoder()) {
        self.session = session
        self.jsonDecoder = jsonDecoder
    }
    
    func request<T: Decodable>(_ url: URL,
                               completion: @escaping (Result<T, NetworkError>) -> Void) {
        var request = URLRequest(url: url)
        request.timeoutInterval = 30
        request.httpMethod = "GET"
        
        session.dataTask(with: request, completionHandler: { [weak self] data, response, error in
            if let error = error {
                completion(.failure(.urlError(error)))
                return
            }
            
            guard let http = response as? HTTPURLResponse else {
                completion(.failure(.invalidResponse))
                return
            }
            
            guard 200..<300 ~= http.statusCode else {
                completion(.failure(.statusCode(http.statusCode)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.unknown))
                return
            }
            
            do {
                let decoded = try self?.jsonDecoder.decode(T.self, from: data)
                if let obj = decoded {
                    completion(.success(obj))
                } else {
                    completion(.failure(.unknown))
                }
            } catch {
                completion(.failure(.decodingError(error)))
            }
        }).resume()
    }
}
