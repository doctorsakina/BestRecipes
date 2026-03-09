//
//  ButtonModel.swift
//  BestRecipes
//
//  Created by Sakina Rajabova on 09/03/26.
//

import Foundation

struct ButtonModel {
    let title: String?
    let type: ButtonType
    let iconName: String?
    let action: () -> Void

    enum ButtonType {
        case getStarted
        
        case continueButton
        // Continue = Start Cooking
        
        // case startCooking
        case seeAll
        case skip
        case favorite
        case tag
        // Tag( Salad, Breakfast...    }
}
