//
//  HapticEffectType.swift
//  NEWSAPP
//
//  Created by RAM JI DUBEY on 17/09/25.
//

import UIKit

enum HapticEffectType {
    case heavy
}

enum HapticGenerator {
    
    static func generate(_ effectType: HapticEffectType) {
        DispatchQueue.global().async {
            switch effectType {
            case .heavy: UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
            }
        }
    }
}
