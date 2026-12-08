//
//  hapticManager.swift
//  CryptoAPI
//
//  Created by vansh gupta on 19/11/26.
//

import Foundation
import Combine
import SwiftUI

class HapticManager {
    
    static private let generator = UINotificationFeedbackGenerator()
    
    static func notification(type: UINotificationFeedbackGenerator.FeedbackType){
        generator.notificationOccurred(type)
    }
}

