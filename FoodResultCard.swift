//
//  FoodResultCard.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/20/25.
//

import SwiftUI


struct FoodResultCard: View {
    
    let food: FDCFood
    let onAdd: () -> Void // new call back
    
    
    
    var body: some View {
        HStack(alignment: .center) {
            // LEFT SIDE — Food Info
            VStack(alignment: .leading, spacing: 6) {
                Text(food.description)
                    .font(.headline)
                    .foregroundColor(.white)

                if let brand = food.brandOwner {
                    Text(brand)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }

                Text("Calories: \(Int(food.calories)) kcal")
                    .foregroundColor(.orange)

                Text("Protein: \(Int(food.protein)) g • Carbs: \(Int(food.carbs)) g • Fat: \(Int(food.fats)) g")
                    .foregroundColor(.gray)
                    .font(.caption)
            }

            Spacer()

            // RIGHT SIDE — Add Button
            Button(action: onAdd) {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
                    .padding(10)
                    .background(Color.gray.opacity(0.8))
                    .foregroundColor(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground).opacity(0.3))
        .cornerRadius(10)
        .frame(maxWidth: .infinity, minHeight: 55)
    }

    
    @ViewBuilder
    private func nutrientTag(_ name: String, value: Double?, suffix: String = "") -> some View {
        if let value = value {
            VStack {
                Text(name)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
                Text("\(Int(value))\(suffix)")
                    .font(.headline)
                    .foregroundColor(.white)
            }
            .padding(6)
            .background(Color.white.opacity(0.15))
            .cornerRadius(10)
        }
    }
}
