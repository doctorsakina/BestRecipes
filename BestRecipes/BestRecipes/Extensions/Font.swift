//
//  Font.swift
//  BestRecipes
//
//  Created by Sakina Rajabova on 06/03/26.
//

// Fonts by Yuliya

import UIKit

extension UIFont {
    
    static func poppinsRegular(size: CGFloat) -> UIFont {
        return UIFont(name: "Poppins-Regular", size: size)!
    }
    
    static func poppinsMedium(size: CGFloat) -> UIFont {
        return UIFont(name: "Poppins-Medium", size: size)!
    }
    
    static func poppinsSemiBold(size: CGFloat) -> UIFont {
        return UIFont(name: "Poppins-SemiBold", size: size)!
    }
    
    static func poppinsBold(size: CGFloat) -> UIFont {
        return UIFont(name: "Poppins-Bold", size: size)!
    }
}

extension UIFont {
    
    static let heading = UIFont.poppinsBold(size: 48)
    static let h1 = UIFont.poppinsBold(size: 48)
    static let h2 = UIFont.poppinsBold(size: 40)
    static let h3 = UIFont.poppinsBold(size: 32)
    static let h4 = UIFont.poppinsBold(size: 24)
    static let h5 = UIFont.poppinsBold(size: 20)
    static let p = UIFont.poppinsBold(size: 16)
}

extension AppModel.FontConfig {
    func uiFont() -> UIFont {
        switch weight {
        case .regular:   return UIFont.systemFont(ofSize: size, weight: .regular)
        case .medium:    return UIFont.systemFont(ofSize: size, weight: .medium)
        case .semibold:  return UIFont.systemFont(ofSize: size, weight: .semibold)
        case .bold:      return UIFont.systemFont(ofSize: size, weight: .bold)
        }
    }
}
