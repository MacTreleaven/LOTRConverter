//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by Macauley Treleaven on 21/11/2025.
//

import SwiftUI

struct SelectCurrency: View {
    @Environment(\.dismiss) var dismiss
    
    //Creating binding variables for top and bottom currency.
    @Binding var topCurrency: Currency
    @Binding var bottomCurrency: Currency

   
    var body: some View {
        ZStack {
            //Parchement Background
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack {
                //Text
                Text("Select the currency you are starting with:")
                    .fontWeight(.bold)
                
                //Currency icons
                //Using bound vairables to display correct currency in icon grid.
                IconGrid(currency: $topCurrency)
                
                
                //Text
                Text("Select the currency you would like to convert to:")
                    .fontWeight(.bold)
                    .padding(.top)
                //Currency icons
                
                //Currency icons
                IconGrid(currency: $bottomCurrency)

                
                //Done
                Button("Done") {
                    dismiss()
                   
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
                
                
            }
            .padding()
            .multilineTextAlignment(.center)
            .foregroundStyle(.black)

            
        }
        
        
    }
}



#Preview {
    // Passing bindable properties to preview.
    @Previewable @State var topCurrency: Currency = .silverPenny
    @Previewable @State var bottomCurrency: Currency = .goldPenny
    SelectCurrency(topCurrency: $topCurrency, bottomCurrency: $bottomCurrency)
}
