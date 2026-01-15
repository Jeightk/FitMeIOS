//
//  BarCodeScannerView.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/20/25.
//

import SwiftUI
import VisionKit

struct BarCodeScannerView: UIViewControllerRepresentable{
    
    @EnvironmentObject private var viewModel: FoodViewModel
    
    func makeUIViewController(context: Context) -> DataScannerViewController {
        let scanner = DataScannerViewController(
            recognizedDataTypes: [.barcode()],
            qualityLevel: .balanced,
            recognizesMultipleItems: false,
            isHighFrameRateTrackingEnabled: true,
            isPinchToZoomEnabled: true
        )
        scanner.delegate = context.coordinator
        return scanner
    }
    
    func updateUIViewController(_ uiViewController: DataScannerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(viewModel: viewModel)
    }
    
    class Coordinator: NSObject, DataScannerViewControllerDelegate {
        let viewModel: FoodViewModel
        //pass viewmodel in bc its a coordinator class which needs it for some rzn
        init(viewModel: FoodViewModel){
            self.viewModel = viewModel
        }
        
        func dataScanner(_ dataScanner: DataScannerViewController,
            didTapOn item: RecognizedItem) {
            switch item {
                case .barcode(let barcode):
                    if let code = barcode.payloadStringValue {
                        print("Scanned barcode:", code)
                        APIHandler.shared.fetchFoodFromBarcode(upc: code) { result in
                            DispatchQueue.main.async {
                                
                                switch result {
                                case .success(let response):
                                    //edamame returns response aka hints
                                    self.viewModel.results = response.foods
                                    
                                    
                                case .failure(let error):
                                    self.viewModel.errorMessage = error.localizedDescription
                                    
                                }
                            }
                        }
                    }
                default: break
                }
            }
        }
}
