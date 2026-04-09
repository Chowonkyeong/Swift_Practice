//
//  ContentView.swift
//  Onboarding
//
//  Created by 조원경 on 3/29/26.
//

import SwiftUI

let gradientColors: [Color] = [
    .gradientTop,
    .gradientBottom
]

struct ContentView: View {
    var body: some View {
        TabView {
            WelcomPage()
            FeaturePage()
        }
        .background(Gradient(colors: gradientColors))
        .tabViewStyle(.page)
        
        .foregroundStyle(.white)
    }
        
}

#Preview {
    ContentView()
}
