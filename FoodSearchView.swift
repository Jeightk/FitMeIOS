//
//  FoodSearchView.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/20/25.
//

import SwiftUI

struct FoodSearchView: View {
    @EnvironmentObject private var viewModel: FoodViewModel
    @State private var showScanner = false
    
    var body: some View{
        mainContent
    }
}

extension FoodSearchView{
    
    //MARK: - Main Content
    private var mainContent: some View{
        VStack{
            
            //search bar
            HStack{
                TextField("Search foods...",text: $viewModel.query)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                Button(action: {
                    viewModel.search()
                }){
                    Image(systemName: "magnifyingglass")
                        .padding(12)
                        .background(LinearGradient(colors: [.red, .white],
                                                   startPoint: .topLeading,
                                                   endPoint: .bottomTrailing))
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            
            .padding(.horizontal)
            .padding(.top)
            
            Spacer().frame(height: 20)
            HStack(spacing: 16){
                scanBarcodeView
                    .frame(maxWidth: .infinity, minHeight: 55)
                
                ManualAddFoodViewButton
                    .frame(maxWidth: .infinity, minHeight: 55)
            }
            .padding()
            .background(
                LinearGradient(colors: [.red, .white],
                               startPoint: .leading,
                               endPoint: .trailing)
            )
            .mask(
                HStack(spacing: 16) {
                    RoundedRectangle(cornerRadius: 10).frame(maxWidth: .infinity, minHeight: 55)
                    RoundedRectangle(cornerRadius: 10).frame(maxWidth: .infinity, minHeight: 55)
                }
                .padding()
            )
            
            //Loading indicator
            if viewModel.isLoading{
                ProgressView("Searching...")
                    .padding()
            }
            
            //error
            if let error = viewModel.errorMessage{
                Text("Error: \(error)")
                    .foregroundColor(.red)
                    .padding()
            }
            
            ScrollView{
                LazyVStack(spacing: 16){
                    ForEach(viewModel.results){ food in
                        //NavigationLink(destination: FoodDetailView(food: food)) {
                         //   FoodResultCard(food: food)
                        //}
                        FoodResultCard(food: food) {
                            viewModel.addToLog(food: food)
                        }
                    }
                }
                .padding()
            }
        }
        
        
        .navigationTitle("Search foods")
    }
    
    
    // MARK: - Add Meal Button
    private var scanBarcodeView: some View {
        NavigationLink(destination: BarCodeScannerView()) {
            Text("Scan Barcode")
                .font(.headline)
                .padding()
                .foregroundColor(.black)
                .cornerRadius(10)
        }
        .padding(.horizontal)
        
    }
    //MARK: - Manually Add meal button
    private var ManualAddFoodViewButton: some View{
        NavigationLink(destination: ManualAddFoodView()) {
            Text("Manually Add Food")
                .font(.headline)
                .padding()
                .foregroundColor(.black)
                .cornerRadius(10)
        }
        .padding(.horizontal)
    }
}
