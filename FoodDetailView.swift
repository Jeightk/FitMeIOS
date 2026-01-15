//
//  FoodDetailView.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/27/25.
//

import SwiftUI

struct FoodDetailView: View {

    @EnvironmentObject var viewModel: FoodViewModel
    let food: FDCFood

    var body: some View {
        VStack(spacing: 20) {

            Text(food.description)
                .font(.title)
                .foregroundColor(.white)
                .padding()

            VStack(alignment: .leading, spacing: 10) {
                Text("Calories: \(Int(food.calories))")
                Text("Protein: \(Int(food.protein)) g")
                Text("Carbs: \(Int(food.carbs)) g")
                Text("Fat: \(Int(food.fats)) g")
            }
            .foregroundColor(.white)
            .font(.headline)

            Button(action: {
                viewModel.addToLog(food: food)
            }) {
                Text("Add to Today's Log")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding()

            Spacer()
        }
        .padding()
        .navigationTitle("Details")
        .background(Color.black.ignoresSafeArea())
    }
}
