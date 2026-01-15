//
//  ManualAddFoodView.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/27/25.
//

import SwiftUI


struct ManualAddFoodView: View {
    @State private var mealName: String = ""
    @State private var mealProtein: Int = 0
    @State private var mealCarb: Int = 0
    @State private var mealFat: Int = 0
    
    
    @EnvironmentObject private var viewModel: FoodViewModel
    
    
    var body: some View {
        header
        
        VStack(alignment: .leading, spacing: 4){
            TextField("Meal Name", text: $mealName)
                .padding(.top)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            Text("Protein")
                .padding(.top)
                .frame(alignment: .leading)
            TextField("0 gs", value: $mealProtein, format: .number)
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.numberPad)
            
            Text("Carb")
                .padding(.top)
                .frame(alignment: .leading)
            TextField("0 gs", value: $mealCarb, format: .number)
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.numberPad)
            
            Text("Fat")
                .padding(.top)
                .frame(alignment: .leading)
            TextField("0 gs", value: $mealFat, format: .number)
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.numberPad)
            
            saveMealButton
                .frame(maxWidth: .infinity, minHeight: 55)
        }
        .padding(.horizontal)
        
        
    }
    
}

extension ManualAddFoodView{
    
    //MARK: Header part
    private var header: some View{
        Text("Insert Meal Below")
            .font(.title)
    }
    
    // MARK: - Save Meal Button
    private var saveMealButton: some View {
        NavigationLink(destination: FoodSearchView()) {
            Text("Save")
                .font(.headline)
                .padding()
                .foregroundColor(.black)
                .cornerRadius(10)
        }
        .padding(.horizontal)
    }
    
}
