//
//  LottieView.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 15/09/25.
//

import SwiftUI
import Lottie

struct LottieView: View {
    let animationFile: String
    let completion: ((Bool) -> Void)?
    
    var body: some View {
        Lottie.LottieView(animation: .named(animationFile))
            .resizable()
            .playing(loopMode: .playOnce)
            .configure { animationView in
                animationView.contentMode = .scaleAspectFill
            }
            .animationDidFinish { completed in
                completion?(completed)
            }
    }
}
