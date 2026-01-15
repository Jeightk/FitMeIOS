//
//  ProfileView.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/25/25.
//

import SwiftUI

struct ProfileView: View{
    @AppStorage("dailyCalorieGoal") private var dailyCalorieGoal: Int = 2000
    @AppStorage("dailyProteinGoal") private var dailyProteinGoal: Int = 150
    @AppStorage("dailyCarbGoal") private var dailyCarbGoal: Int = 150
    @AppStorage("dailyFatsGoal") private var dailyFatsGoal: Int = 150

    var body: some View {
        Form {
            Section(header: Text("Daily Goals")) {

                Stepper("Calorie Goal: \(dailyCalorieGoal) kcal", value: $dailyCalorieGoal, in: 500...6000, step: 50)

                Stepper("Protein Goal: \(dailyProteinGoal) g", value: $dailyProteinGoal, in: 20...400, step: 5)
                
                Stepper("Carbs Goal: \(dailyCarbGoal) g", value: $dailyCarbGoal, in: 20...400, step: 5)
                
                Stepper("Fats Goal: \(dailyFatsGoal) g", value: $dailyFatsGoal, in: 20...400, step: 5)
            }
        }
        .navigationTitle("Profile")
    }
}
