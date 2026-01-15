//
//  FoodResponse.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/19/25.
//

import Foundation


struct FoodResponse: Codable {
    let parsed: [ParsedItem]?
    let hints: [HintItem]?
}

struct ParsedItem: Codable {
    let food: FoodItem?
}

struct HintItem: Codable {
    let food: FoodItem?
}

struct FoodItem: Codable {
    let label: String?
    let nutrients: Nutrients?
    
    let foodId: String?
    let category: String?
    let categoryLabel: String?
}

struct Nutrients: Codable {
    let calories: Double?
    let protein: Double?
    let fat: Double?
    let carbs: Double?
    
    enum CodingKeys: String, CodingKey {
        case calories = "ENERC_KCAL"
        case protein = "PROCNT"
        case fat = "FAT"
        case carbs = "CHOCDF"
    }
}

//Only for logging the food item

struct LogItem: Identifiable, Codable{
    var id = UUID()
    let name: String
    let calories: Double
    let protein: Double
    let fat: Double
    let carbs: Double
    let date: Date //automatically creates date to store
}

//For displaying food
struct FoodLogGroup: Identifiable{
    let id = UUID()
    let date: Date
    let items: [LogItem]
}

//new fdc api usage

struct FDCSearchResponse: Codable {
    let foods: [FDCFood]
}
struct FDCFood: Identifiable, Codable{
    let description: String
    let fdcId: Int
    let brandOwner: String?
    let foodNutrients: [FDCNutrient]
    
    var id: Int { fdcId }
    // Shortcuts to nutrients
    var calories: Double {
        foodNutrients.first(where: { $0.nutrientName == "Energy" })?.value ?? 0
    }

    var protein: Double {
        foodNutrients.first(where: { $0.nutrientName == "Protein" })?.value ?? 0
    }
    var fats: Double {
        foodNutrients.first(where: { $0.nutrientName == "Total lipid (fat)" })?.value ?? 0
    }
    var carbs: Double {
        foodNutrients.first(where: { $0.nutrientName == "Carbohydrate, by difference" })?.value ?? 0
    }
}

struct FDCNutrient: Codable{
    let nutrientName: String
    let unitName: String
    let value: Double
}

struct FDCSingleFood: Codable{
    let description: String
    let fdcId: Int
    let foodNutrients: [FDCNutrient]
}
