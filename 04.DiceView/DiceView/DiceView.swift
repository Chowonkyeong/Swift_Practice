//
//  DiceView.swift
//  DiceView
//
//  Created by 조원경 on 3/30/26.
//

import SwiftUI

struct DiceView: View {
    @State var numberOfPips: Int=1
     
     var body: some View {
         VStack{
             Image(systemName: "die.face.\(numberOfPips).fill")
                 .resizable()
                 .frame(maxWidth: 100, maxHeight: 100)
                 .aspectRatio(1, contentMode: .fit)
                 .foregroundStyle(.red,.white)
             //가로세로 비율을 1로 설정하고
             //.fit콘텐츠 모드는 이미지의 가로세로 비율이 사용 가능한 공간과 다를 경우, 이미지가 더 짧은 축으로 축소되어 다른 축에 빈 공간을 남기는 것을 의미합니다.
             
             Button("Roll"){
                 withAnimation{
                     numberOfPips = Int.random(in:1...6)
                 }
             }
             .buttonStyle(.bordered)
             
         }
     }
}

#Preview {
    DiceView()
}
