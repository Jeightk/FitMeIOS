//
//  FoodLogView.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/20/25.
//

import SwiftUI

struct FoodLogView: View {
    
    @EnvironmentObject private var viewModel: FoodViewModel
    
    //var groupedByDate: [String: [FoodItem]]{
        //let formatter = DateFormatter()

    
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(viewModel.groupedByDate) { group in

                    let totalCalories = group.items.reduce(0) { sum, item in
                        sum + item.calories
                    }
                    

                    let isOverGoal = Int(totalCalories) > 1500

                    VStack(alignment: .leading, spacing: 8) {

                        // DATE + TOTAL CALS
                        Text("\(group.date.formatted(date: .long, time: .omitted)) - Total Calories: \(Int(totalCalories))")
                            .font(.headline)
                            .foregroundColor(.white)

                        Divider().background(Color.white.opacity(0.3))

                        // ITEMS FOR THIS DATE
                        ForEach(group.items) { item in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.name)
                                    .font(.subheadline)
                                    .foregroundColor(.white)

                                Text("Calories: \(Int(item.calories))")
                                    .foregroundColor(.gray)
                                    .font(.caption)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground).opacity(0.2))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(isOverGoal ? .red : .green, lineWidth: 2)
                    )
                    .cornerRadius(12)
                }
            }
            .padding()
        }
    }

}

#Preview {
    FoodLogView()
}
