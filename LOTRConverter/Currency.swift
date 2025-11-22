//
//  Currency.swift
//  LOTRConverter
//
//  Created by Macauley Treleaven on 21/11/2025.
//
import SwiftUI
//CaseIterable making it iterable as an array
enum Currency: Double, CaseIterable, Identifiable{
    case copperPenny = 6400
    case silverPenny = 64
    case silverPiece = 16
    case goldPenny = 4
    case goldPiece = 1
    case platinumPiece = 0.25
    
    var id: Currency { self }
    
    var image: ImageResource {
        switch self {
        case .copperPenny:
                .copperpenny
        case .silverPenny:
                .silverpenny
        case .silverPiece:
                .silverpiece
        case .goldPenny:
                .goldpenny
        case .goldPiece:
                .goldpiece
        case .platinumPiece:
                .goldpiece
        }
        
    }
    
    var name: String{
        switch self {
        case .copperPenny:
            "Copper Penny"
        case .silverPenny:
            "Silver Penny"
        case .silverPiece:
            "Silver Piece"
        case .goldPenny:
            "Gold Penny"
        case .goldPiece:
            "Gold Piece"
        case .platinumPiece:
            "Platinum Piece"
        }
    }
    //Using paremeter labels to make it more english like - the underscore and to make it easier to pass in parameters.
    func convert(_ amountString: String, to currency: Currency) -> String {
        //guard used to not crash the app if the conversion fails
        guard let doubleAmount = Double(amountString) else {
            return ""
        }
        let convertedAmount = (doubleAmount / self.rawValue) * currency.rawValue

        
        //Converting the string to a 2 decimal place and returning
        return String(format: "%.2f", convertedAmount)
    }

}
