//
//  ContentView.swift
//  LOTRConverter
//
//  Created by Macauley Treleaven on 21/11/2025.
//

import SwiftUI
import TipKit

struct ContentView: View {
    
    init() {
        // Load saved currencies from UserDefaults if available (Double-backed enum)
        if let leftRaw = UserDefaults.standard.value(forKey: "leftCurrency") as? Double,
           let savedLeft = Currency(rawValue: leftRaw) {
            _leftCurrency = State(initialValue: savedLeft)
        } else {
            _leftCurrency = State(initialValue: .silverPiece)
        }

        if let rightRaw = UserDefaults.standard.value(forKey: "rightCurrency") as? Double,
           let savedRight = Currency(rawValue: rightRaw) {
            _rightCurrency = State(initialValue: savedRight)
        } else {
            _rightCurrency = State(initialValue: .goldPiece)
        }
    }
    
    @State var showExchangeInfo = false
    @State var showSelectCurrency = false
    
    @State var leftAmount = ""
    @State var rightAmount = ""
    
    //Specifying which text box is being entered into to prevent conflicts between converted values
    
    @FocusState var leftTyping
    @FocusState var rightTyping
    
    @State var leftCurrency: Currency = .silverPiece
    @State var rightCurrency: Currency = .goldPiece
    
    //Instance of currency tip
    
    let currencyTip = CurrencyTip()
 
    
    var body: some View {
        
        ZStack {
            // Backgrounf image
            Image(.background)
                .resizable()
                .ignoresSafeArea()
            
            VStack {
                //Prancing pony image
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height:200)
                
                //Currency exchange text
                Text("Currency Exchange")
                    .font(.title)
                    .foregroundStyle(.white)
                    .bold(true)
                
                //Conversion
                HStack{
                    VStack{
                        ConversionChoice(
                            image: leftCurrency.image,
                            name: leftCurrency.name,
                            amount: $leftAmount,
                            isTyping: $leftTyping,
                            keyboardAlignment: .leading
                        )
                        .onTapGesture {
                            showSelectCurrency.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        }
                        .popoverTip(currencyTip, arrowEdge: .bottom)
                        .onChange(of: leftAmount) {
                            if leftTyping {
                                rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
                            }
                        }
                    }
                    
                    //Equal Sign
                    
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                        
                    VStack{
                        ConversionChoice(
                            image: rightCurrency.image,
                            name: rightCurrency.name,
                            amount: $rightAmount,
                            isTyping: $rightTyping,
                            keyboardAlignment: .trailing
                        )
                        .onTapGesture {
                            showSelectCurrency.toggle()
                        }
                        .onChange(of: rightAmount) {
                            if rightTyping {
                                leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
                            }
                        }
                    }
                }
                
                
                //Info
                
                //Black background behind currency coverter with capsule shape
                .padding()
                .background(.black.opacity(0.50))
                .clipShape(.capsule)
                
                //Pushing button to the bottom
                Spacer()
                
                HStack {
                    Spacer()
                    Button {
                        showExchangeInfo.toggle()
                        print("showExchangeInfo value: \(showExchangeInfo)")
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    //Pushing button away from edge of the screen
                    .padding(.trailing)
                    // Toggling the sheet true/false.
                    
                    
                    .task {
                        //Try if fails, don't bother
                        try? Tips.configure()
                    }
                    .onChange(of: leftCurrency) {
                        leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
                        UserDefaults.standard.set(leftCurrency.rawValue, forKey: "leftCurrency")
                    }
                    
                    .onChange(of: rightCurrency) {
                        rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
                        UserDefaults.standard.set(rightCurrency.rawValue, forKey: "rightCurrency")
                    }
                    .sheet(isPresented: $showExchangeInfo) {
                        ExchangeInfo()
                    }
                    
                    //Toggling the currency selection sheet
                    .sheet(isPresented: $showSelectCurrency) {
                        SelectCurrency(topCurrency: $leftCurrency, bottomCurrency: $rightCurrency)
                    }
                }
                
                
                
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            leftTyping = false
            rightTyping = false
        }
           
//            .border(.blue)
    }
}

#Preview {
    ContentView()
}
