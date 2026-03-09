//
//  Untitled.swift
//  BestRecipes
//
//  Created by Sakina Rajabova on 06/03/26.
//

// Colors by Yuliya

import UIKit

extension UIColor {
    
    // MARK: - Neutral
    static let neutral100 = UIColor(hex: "#181818")
    static let neutral90 = UIColor(hex: "#303030")
    static let neutral80 = UIColor(hex: "#484848")
    static let neutral70 = UIColor(hex: "#606060")
    static let neutral60 = UIColor(hex: "#797979")
    static let neutral50 = UIColor(hex: "#919191")
    static let neutral40 = UIColor(hex: "#A9A9A9")
    static let neutral30 = UIColor(hex: "#C1C1C1")
    static let neutral20 = UIColor(hex: "#D8D9D9")
    static let neutral10 = UIColor(hex: "#F1F1F1")
    static let neutral0 = UIColor(hex: "#FFFFFF")
    
    // MARK: - Primary
    static let primary100 = UIColor(hex: "#396022")
    static let primary90 = UIColor(hex: "#447329")
    static let primary80 = UIColor(hex: "#508630")
    static let primary70 = UIColor(hex: "#589936")
    static let primary60 = UIColor(hex: "#67AC30")
    static let primary50 = UIColor(hex: "#E23E3E")
    static let primary40 = UIColor(hex: "#B0C557")
    static let primary30 = UIColor(hex: "#9CD27C")
    static let primary20 = UIColor(hex: "#F3B2B2")  
    static let primary10 = UIColor(hex: "#D5ECC7")
    static let primary0 = UIColor(hex: "#F1F9EC")
    
    // MARK: - Secondary
    static let secondary100 = UIColor(hex: "#804E00")
    static let secondary90 = UIColor(hex: "#995E00")
    static let secondary80 = UIColor(hex: "#B36D00")
    static let secondary70 = UIColor(hex: "#CC7D00")
    static let secondary60 = UIColor(hex: "#E6BC00")
    static let secondary50 = UIColor(hex: "#FF9C00")
    static let secondary40 = UIColor(hex: "#FFA61A")
    static let secondary30 = UIColor(hex: "#FFB44D")
    static let secondary20 = UIColor(hex: "#FFCE80")
    static let secondary10 = UIColor(hex: "#FFE1B3")
    static let secondary0 = UIColor(hex: "#FFF5E6")
    
    // MARK: - Rating
    static let rating100 = UIColor(hex: "#FFB661")
    
    // MARK: - Error
    static let error100 = UIColor(hex: "#E04E00")
    static let error10 = UIColor(hex: "#FFD5D0")
    
    // MARK: - Green / Success
    static let success100 = UIColor(hex: "#31B057")
    static let success10 = UIColor(hex: "#EAF7EE")
}

extension UIColor {
    
    convenience init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        
        let r, g, b: UInt64
        
        switch hex.count {
        case 6:
            (r, g, b) = (int >> 16, int >> 8 & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (1, 1, 1)
        }
        
        self.init(
            red: CGFloat(r) / 255,
            green: CGFloat(g) / 255,
            blue: CGFloat(b) / 255,
            alpha: 1
        )
    }
}

extension AppModel.ColorConfig {
    var uiColor: UIColor {
        switch self {
      
        case .neutral100: return .neutral100
        case .neutral90:  return .neutral90
        case .neutral80:  return .neutral80
        case .neutral70:  return .neutral70
        case .neutral60:  return .neutral60
        case .neutral50:  return .neutral50
        case .neutral40:  return .neutral40
        case .neutral30:  return .neutral30
        case .neutral20:  return .neutral20
        case .neutral10:  return .neutral10
        case .neutral0:   return .neutral0
            
        case .primary100: return .primary100
        case .primary90:  return .primary90
        case .primary80:  return .primary80
        case .primary70:  return .primary70
        case .primary60:  return .primary60
        case .primary50:  return .primary50
        case .primary40:  return .primary40
        case .primary30:  return .primary30
        case .primary20:  return .primary20
        case .primary10:  return .primary10
        case .primary0:   return .primary0
            
   
        case .secondary100: return .secondary100
        case .secondary90:  return .secondary90
        case .secondary80:  return .secondary80
        case .secondary70:  return .secondary70
        case .secondary60:  return .secondary60
        case .secondary50:  return .secondary50
        case .secondary40:  return .secondary40
        case .secondary30:  return .secondary30
        case .secondary20:  return .secondary20
        case .secondary10:  return .secondary10
        case .secondary0:   return .secondary0
            
       
        case .rating100: return .rating100
        case .error100:  return .error100
        case .error10:   return .error10
        case .success100: return .success100
        case .success10:  return .success10
            
        }
    }
}
