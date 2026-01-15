//
//  APIHandler.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/19/25.
//

import Foundation


class APIHandler {
    static let shared = APIHandler()
    
    private let apiKey = "TF8k6Q2b9V2jdH7JtLIIXrj5gBCwLcksJGoKj6dw"
    
    func fetchFoodData(query: String, completion: @escaping (Result<FDCSearchResponse, Error>) -> Void) {
        
        guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
            return
        }
        
        let urlString = "https://api.nal.usda.gov/fdc/v1/foods/search?query=\(encodedQuery)&api_key=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: -1)))
                return
            }
            
            
            
            do {
                let decoded = try JSONDecoder().decode(FDCSearchResponse.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }
            
        }.resume()
    }
    func fetchFoodDetails(fdcId: Int, completion: @escaping (Result<FDCSingleFood, Error>) -> Void) {

            let urlString = "https://api.nal.usda.gov/fdc/v1/food/\(fdcId)?api_key=\(apiKey)"
            
            guard let url = URL(string: urlString) else { return }

            URLSession.shared.dataTask(with: url) { data, response, error in
                if let error = error {
                    completion(.failure(error))
                    return
                }
                
                guard let data = data else {
                    completion(.failure(NSError(domain: "No data", code: -1)))
                    return
                }
                
                do {
                    let decoded = try JSONDecoder().decode(FDCSingleFood.self, from: data)
                    completion(.success(decoded))
                } catch {
                    completion(.failure(error))
                }
            }.resume()
        }
    
    func fetchFoodFromBarcode(upc: String, completion: @escaping (Result<FDCSearchResponse, Error>) -> Void) {

        let urlString = "https://api.nal.usda.gov/fdc/v1/foods/search?query=\(upc)&api_key=\(apiKey)"

        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: -1)))
                return
            }

            do {
                let decoded = try JSONDecoder().decode(FDCSearchResponse.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }

        }.resume()
    }

}
