//
//  ExchangeRate.swift
//  LOTRConverter
//
//  Created by Macauley Treleaven on 21/11/2025.
//

import SwiftUI

struct ExchangeRate: View {
    //Adding parameters to view to create custom versions of views
    let leftImage: ImageResource
    let rightImage: ImageResource
    let text: String
    
    var body: some View {
        HStack{
            
            //Left Currecy image
            Image(leftImage)
                .resizable()
                .scaledToFit()
                .frame(width: 33)
            
            
            //Exchange rate text
            Text(text)
            
            //Right Currency image
            Image(rightImage)
                .resizable()
                .scaledToFit()
                .frame(width: 33)
            

        }
        
    }
}



#Preview {
    ExchangeRate(leftImage: .silverpiece, rightImage: .silverpenny, text: "1 Silver Piece = 4 Silver Pennies" )
}
