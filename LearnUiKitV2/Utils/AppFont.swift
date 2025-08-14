//
//  AppFont.swift
//  LearnUiKit
//
//  Created by Muhamad Alif Anwar on 19/07/25.
//

import UIKit

struct AppFont {
    
    // disini bisa make custom sesuaikan dengan figma
    
//    private enum CustomFont: String {
//        case regular = "Montserrat-Regular"
//        case semibold = "Montserrat-SemiBold"
//        case bold = "Montserrat-Bold"
//        case italic = "Montserrat-Italic"
//    }
    
    // Helper untuk mengambil font dengan weight
    static func customFont(size: CGFloat, weight: UIFont.Weight = .regular) -> UIFont {
//        let fontName: String
        //        switch weight {
        //        case .bold, .heavy, .black:
        //            fontName = CustomFont.bold.rawValue
        //        case .semibold, .medium:
        //            fontName = CustomFont.semibold.rawValue
        //        defaultŻ
        //            fontName = CustomFont.regular.rawValue
        //        }
        //        return UIFont(name: fontName, size: size) ?? UIFont.systemFont(ofSize: size, weight: weight)
        
        return UIFont.systemFont(ofSize: size, weight: weight)
    }
    
    // Title Styles
    static let title1 = AppFont.customFont(size: 32, weight: .semibold)
    static let title2 = AppFont.customFont(size: 24, weight: .semibold)
    static let title3 = AppFont.customFont(size: 20, weight: .regular)
    
    // Body & Caption
    static let body = AppFont.customFont(size: 16, weight: .regular)
    static let bodyBold = AppFont.customFont(size: 16, weight: .bold)
    static let caption = AppFont.customFont(size: 12, weight: .regular)
}


/**

 // ini untuk custom
 AppFont.custom(32, weight: .semibold)
 
 // kalo ga
 AppFont.semibold
 */
