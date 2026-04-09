//
//  ContentView.swift
//  Pick-a-Pal
//
//  Created by 조원경 on 3/30/26.
//

import SwiftUI

struct ContentView: View {
    @State var names: [String] = ["Elisha", "Andre", "Jasmine", "Po-Chun"]
    @State var nameToAdd = ""
    @State var pickedName = ""
    @State var shouldRemovePickedName = false
    
    var body: some View {
        VStack{
            VStack(spacing: 8) {
                Image(systemName: "person.3.sequence.fill")
                    .foregroundStyle(.tint)
                    .symbolRenderingMode(.hierarchical)
                Text("Pick-a-Pal")
            }
            .font(.title)
            .bold()
            
            Text(pickedName.isEmpty ? " ": pickedName)
                .font(.title2)
                .bold()
                .foregroundStyle(.tint)
            
            List{
                ForEach(names, id: \.description) {
                    //                여기서 name은 내가 설정한 이름
                    name in Text(name)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            TextField("Add Name", text: $nameToAdd)
                .autocorrectionDisabled()
                .onSubmit {
                    if !nameToAdd.isEmpty {
                        names.append(nameToAdd)
                        nameToAdd = ""
                    }
                }
            
            Divider()
            
            Toggle("Remove when picked", isOn: $shouldRemovePickedName)
            //            $가 뒤에 나오는 바뀔 혹은 연동될 값의 위치를 알려줌
            //            즉 이는 연결되어서 어느 한쪽이 바뀌면 연동됨
            
            Button{
                if let randomName = names.randomElement(){
                    pickedName = randomName
                    if shouldRemovePickedName{
                        names.removeAll{
                            name in
                            return (name==randomName)
                        }
                        
                    }
                    
                } else {
                    pickedName = ""
                }
            } label: {
                Text("Pick Random Name")
                    .padding(.vertical, 8)
                    .padding(.horizontal, 16)
            }
            .buttonStyle(.borderedProminent)
            .font(.title2)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
