//
//  WelcomPage.swift
//  Onboarding
//
//  Created by 조원경 on 3/29/26.
//

import SwiftUI

struct WelcomPage: View {
    var body: some View {
        VStack(){
            ZStack{
                RoundedRectangle(cornerRadius: 30)
                    .frame(width: 150, height: 150)
                    .foregroundStyle(Color.cyan)
            
                Image(systemName: "heart.fill")
                    .font(.system(size:70))
                    .foregroundStyle(.white)
            }
            Text("Welcome to my App")
                .font(.title)
                .fontWeight(.semibold)
                .padding(.top)
//                .border(.black, width: 1.5)
            
            Text("설명")
                .font(.title2)
        }
//        .border(.orange, width: 1.5)
//        .padding()
//        .border(.pink, width: 1.5)
    }
}

#Preview {
    WelcomPage()
}
