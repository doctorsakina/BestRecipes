//
//  AppModel.swift
//  BestRecipes
//
//  Created by Sakina Rajabova on 06/03/26.
//

// AppModel by Yuliya

import UIKit

struct AppModel {
    let title: String
    let labels: [LabelConfig]
    
    // MARK: - Label Configuration
    struct LabelConfig {
        let text: String
        let font: FontConfig
        let color: ColorConfig
    }
    
    // MARK: - Font Configuration
    struct FontConfig {
        let size: CGFloat
        let weight: FontWeight
        
        enum FontWeight {
            case regular
            case medium
            case semibold
            case bold
        }
    }
    
    // MARK: - Color Configuration
    enum ColorConfig {
        case neutral100
        case neutral90
        case neutral80
        case neutral70
        case neutral60
        case neutral50
        case neutral40
        case neutral30
        case neutral20
        case neutral10
        case neutral0
        
        case primary100
        case primary90
        case primary80
        case primary70
        case primary60
        case primary50
        case primary40
        case primary30
        case primary20
        case primary10
        case primary0
        
        case secondary100
        case secondary90
        case secondary80
        case secondary70
        case secondary60
        case secondary50
        case secondary40
        case secondary30
        case secondary20
        case secondary10
        case secondary0
        
        case rating100
        
        case error100
        case error10
        
        case success100
        case success10
    }
}
