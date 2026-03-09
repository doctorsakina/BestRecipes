//
//  Button.swift
//  BestRecipes
//
//  Created by Sakina Rajabova on 07/03/26.
//

import UIKit

extension UIButton {

    // MARK: - Get Started
    static func getStarted() -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle("Get started", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont(name: "Poppins-SemiBold", size: 16) ?? .systemFont(ofSize: 16, weight: .semibold)
        button.backgroundColor = .primary50
        button.layer.cornerRadius = 8
        button.contentEdgeInsets = UIEdgeInsets(top: 16, left: 32, bottom: 16, right: 32)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }

    // MARK: - Continue / Start Cooking
    static func continueButton(title: String = "Continue") -> UIButton {
        var config = UIButton.Configuration.filled()
        config.title = title
        config.baseBackgroundColor = .primary50
        config.baseForegroundColor = .white
        
        var titleAttr = AttributedString(title)
        titleAttr.font = UIFont(name: "Poppins-Medium", size: 20) ?? .systemFont(ofSize: 20, weight: .medium)
        config.attributedTitle = titleAttr
        config.cornerStyle = .capsule
        config.contentInsets = NSDirectionalEdgeInsets(top: 2, leading: 50, bottom: 2, trailing: 50)
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }

    // MARK: - See All
    static func seeAll() -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle("See all →", for: .normal)
        button.setTitleColor(.primary50, for: .normal)
        button.titleLabel?.font = UIFont(name: "Poppins-SemiBold", size: 14) ?? .systemFont(ofSize: 14, weight: .semibold)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }

    // MARK: - Skip
    static func skip() -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle("Skip", for: .normal)
        button.setTitleColor(.neutral60, for: .normal)
        button.titleLabel?.font = UIFont(name: "Poppins-Medium", size: 10) ?? .systemFont(ofSize: 10, weight: .medium)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }

    // MARK: - Favorite
    
    static func bookmark(isSelected: Bool = false) -> UIButton {
        let button = UIButton(type: .system)
      
        let imageName = isSelected ? "bookmarkActive" : "bookmarkInactive"
        let image = UIImage(named: imageName)?.withRenderingMode(.alwaysTemplate)
        button.setImage(image, for: .normal)
        
        button.tintColor = isSelected ? .primary50 : .neutral60
        
        button.backgroundColor = .white
        button.layer.cornerRadius = 16
        
        button.imageView?.contentMode = .scaleAspectFit
        button.contentHorizontalAlignment = .fill
        button.contentVerticalAlignment = .fill
        button.imageEdgeInsets = UIEdgeInsets(top: 4, left: 4, bottom: 4, right: 4)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 32).isActive = true
        button.heightAnchor.constraint(equalToConstant: 32).isActive = true
       
        button.layer.shadowColor = UIColor(hex: "#202020").cgColor
        button.layer.shadowOpacity = 0.15
        button.layer.shadowOffset = CGSize(width: 0, height: 8)
        button.layer.shadowRadius = 25
        
        return button
    }
    
    // MARK: - Tag 
    static func tag(title: String, isActive: Bool = false) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(isActive ? .white : .primary20, for: .normal)
        button.titleLabel?.font = UIFont(name: "Poppins-SemiBold", size: 12) ?? .systemFont(ofSize: 12, weight: .semibold)
        button.backgroundColor = isActive ? .primary50 : .white
        button.layer.cornerRadius = 9
        button.contentEdgeInsets = UIEdgeInsets(top: 4, left: 12, bottom: 4, right: 12)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }
}
