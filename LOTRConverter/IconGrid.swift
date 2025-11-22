//
//  IconGrid.swift
//  LOTRConverter
//
//  Created by Macauley Treleaven on 21/11/2025.
//

import SwiftUI

struct IconGrid: View {
    //Binding bariable to ensure correct currency is selected
    @Binding var currency: Currency
    
    
    var body: some View {
        
        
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
        
    }
}


#Preview {
    @Previewable @State var currency: Currency = .silverPiece
        IconGrid(currency: $currency)
}
