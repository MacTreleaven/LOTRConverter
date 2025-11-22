//
//  CurrencyIcon.swift
//  LOTRConverter
//
//  Created by Macauley Treleaven on 21/11/2025.
//

import SwiftUI

struct CurrencyIcon: View {
    @Environment(\.dismiss) var dismiss
    let image: ImageResource
    let text: String
    
    
    var body: some View {
        
        //Currency icons
        ZStack(alignment: .bottom){
            Image(image)
                .resizable()
                .scaledToFit()
            
            //Currency name
            Text(text)
                .padding(3)
                .font(.caption)
            //Infinity stretch to edges of parent view - VStack (100)
                .frame(maxWidth: .infinity)
                .background(.brown.opacity(0.75))
        }
        .padding(3)
        .frame(width: 100, height: 100)
        .background(.brown)
        .clipShape(.rect(cornerRadius: 25))
        
        
    }
}
#Preview {
    CurrencyIcon(image: .copperpenny, text: "Copper Penny")
}
