//
//  ConversionChoice.swift
//  LOTRConverter
//
//  Created by Macauley Treleaven on 22/11/2025.
//

import SwiftUI

struct ConversionChoice: View {
    
    let image: ImageResource
    let name: String
    @Binding var amount: String
    let isTyping: FocusState<Bool>.Binding
    var keyboardAlignment: TextAlignment = .leading
    
    init(image: ImageResource, name: String, amount: Binding<String>, isTyping: FocusState<Bool>.Binding, keyboardAlignment: TextAlignment = .leading) {
        self.image = image
        self.name = name
        self._amount = amount
        self.isTyping = isTyping
        self.keyboardAlignment = keyboardAlignment
    }
    
    var body: some View {
        VStack {
            HStack {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 33)
                Text(name)
                    .font(.headline)
                    .foregroundStyle(.white)
                Spacer(minLength: 0)
            }
            .padding(.bottom, -5)
            TextField("Amount", text: $amount)
                .textFieldStyle(.roundedBorder)
                .multilineTextAlignment(keyboardAlignment)
                .focused(isTyping)
        }
    }
}

