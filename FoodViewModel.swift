//
//  FoodViewModel.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/19/25.
//

import Foundation
import SwiftUI

class FoodViewModel: ObservableObject{
    @Published var query: String = ""
    @Published var results: [FDCFood] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    @Published var totalCalories: Double = 0
    @Published var totalProtein: Double = 0
    @Published var totalFats: Double = 0
    @Published var totalCarbs: Double = 0
    
    //adding item to food log
    @Published var searchResults: [ParsedItem] = []
    @AppStorage("foodLogStorage") private var foodLogData: Data = Data()
    @Published var foodLog: [LogItem] = [] {
        didSet{
            saveFoodLog()
        }
    }
    
    init(){
        loadFoodLog()
    }
    
    
    func addToLog(food: FDCFood){
        print("ADDED FOOD!")
        let item = LogItem(name: food.description, calories: food.calories, protein: food.protein, fat: food.fats, carbs: food.carbs, date: Date())
        
        addUpMacros(calories: food.calories, protein: food.protein, fat: food.fats, carbs: food.carbs)
        foodLog.append(item)
        print(foodLog)
    }
    
    func addUpMacros(calories: Double, protein: Double, fat: Double, carbs: Double){
        totalCalories+=calories
        totalProtein+=protein
        totalFats+=fat
        totalCarbs+=carbs
        
    }
    
    var groupedByDate: [FoodLogGroup] {
        let grouped = Dictionary(grouping: foodLog) { item in
            Calendar.current.startOfDay(for: item.date)
        }

        return grouped
            .map { FoodLogGroup(date: $0.key, items: $0.value) }
            .sorted { $0.date > $1.date }
    }


    
    //clicking search when adding a new meal
    func search(){
        print("Searching")
        guard !query.isEmpty else {
            results = []
            return
        }
        
        isLoading = true
        APIHandler.shared.fetchFoodData(query: query){ [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                switch result {
                case .success(let response):
                    //edamame returns response aka hints
                    self?.results = response.foods
                    
                    
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    
                }
            }
        }
    }
    
    private func saveFoodLog() {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(foodLog) {
            foodLogData = encoded
        }
    }
    private func loadFoodLog() {
        let decoder = JSONDecoder()
        if let decoded = try? decoder.decode([LogItem].self, from: foodLogData) {
            foodLog = decoded
        }
    }
    
}
