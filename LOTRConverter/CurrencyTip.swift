//
//  CurrencyTip.swift
//  LOTRConverter
//
//  Created by Macauley Treleaven on 22/11/2025.
//

import TipKit

struct CurrencyTip: Tip {
    var title = Text("Change Currency")
    
    var message: Text?  = Text("You can tap the left or right currency to bring up the Select Currecy screen.")
    
    var image: Image? = Image(systemName: "hand.tap.fill")
}
