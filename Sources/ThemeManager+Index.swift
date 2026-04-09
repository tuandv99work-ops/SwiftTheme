//
//  ThemeManager+Index.swift
//  SwiftTheme
//
//  Created by Gesen on 16/9/18.
//  Copyright © 2016年 Gesen. All rights reserved.
//

import UIKit

extension ThemeManager {
    
    public class func colorElement(for array: [UIColor]) -> UIColor? {
        guard let color = element(for: array) else { return nil }
        return color
    }
    
    public class func imageElement(for array: [String]) -> UIImage? {
        guard let imageName = element(for: array) else { return nil }
        guard let image = UIImage(named: imageName as String) else {
            print("SwiftTheme WARNING: Not found image name '\(imageName)' in array: \(array)[\(currentThemeIndex)]")
            return nil
        }
        return image
    }
    
    public class func element<T>(for array: [T]) -> T? {
        let index = ThemeManager.currentThemeIndex
        guard  array.indices ~= index else {
            print("SwiftTheme WARNING: Not found element in array: \(array)[\(currentThemeIndex)]")
            return nil
        }
        return array[index]
    }
    
}
