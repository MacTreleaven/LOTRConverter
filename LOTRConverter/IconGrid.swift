//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by Macauley Treleaven on 21/11/2025.
//

import SwiftUI

struct SelectCurrency: View {
    @Environment(\.dismiss) var dismiss
    @State var currency: Currency

   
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
                LazyVGrid(columns: [GridItem(), GridItem(), GridItem()]){
                    //Using enum structure to loop
                    ForEach(Currency.allCases) { currency in
                        if self.currency == currency {
                            CurrencyIcon(image: currency.image, text: currency.name)
                                .shadow(color:.black, radius: 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius:25)
                                        .stroke(lineWidth: 3)
                                        .opacity(0.5)
                                }
                        }
                        else {
                            CurrencyIcon(image: currency.image, text: currency.name)
                                .onTapGesture {
                                    self.currency = currency
                                }
                            
                        }
                        
                    }
                }
            
                
                
                //Text
                Text("Select the currency you would like to convert to:")
                    .fontWeight(.bold)
                //Currency icons
                
                //Currency icons
               
                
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

            
        }
        
        
    }
}



#Preview {
    SelectCurrency(currency: .silverPiece)
}
