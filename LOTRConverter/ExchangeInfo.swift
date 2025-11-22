//
//  ExchangeInfo.swift
//  LOTRConverter
//
//  Created by Macauley Treleaven on 21/11/2025.
//

import SwiftUI

struct ExchangeInfo: View {
    //Exposes the value of the boolean to toggle the sheet
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack{
            //Background image
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack{
                //Title Text
                Text("Exchange Rates")
                    .font(.largeTitle)
                    .tracking(2)
                
                //Description text
                Text("Here at the Prancing Pony, we are happy to offer you a place where you can exchange all the known currencies in the entire world except one. We used to take Brandy Bucks, but after finding out that it was a person instead of a piece of paper, we realized it had no value to us. Below is a simple guide to our currency exchange rates:")
                    .font(.title3)
                    .italic(true)
                    .padding(20)
                    
                //Exchange Rates
                //Creating custom views by providing parameter.
                
                ExchangeRate(leftImage: .goldpiece, rightImage: .goldpenny, text: "1 Gold Piece = 4 Gold Pennies")
                ExchangeRate(leftImage: .goldpenny, rightImage: .silverpiece, text: "1 Gold Penny = 4 Silver Pieces")
                ExchangeRate(leftImage: .silverpiece, rightImage: .silverpenny,text: "1 Silver Piece = 4 Silver Pennies" )
                ExchangeRate(leftImage: .silverpenny, rightImage: .copperpenny, text: "1 Silver Penny = 100 Copper Pennies")
                ExchangeRate(leftImage: .goldpiece, rightImage: .goldpiece, text: "1 Platinum Piece = 4 Gold Pieces")
               
                
                //Done Button
                Button("Done") {
                    dismiss()
                   
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
                
                
            }
            .foregroundStyle(.black)
            
        }
    }
}

#Preview {
    ExchangeInfo()
}

