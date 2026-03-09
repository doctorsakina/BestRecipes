//
//  ButtonView.swift
//  BestRecipes
//
//  Created by Sakina Rajabova on 09/03/26.
//

import Foundation

protocol ButtonView: AnyObject {
    func displayButtons(_ buttons: [ButtonModel])
    func showButtonTapped(message: String)
}
