//
//  card.swift
//  Actividad2
//
//  Created by WIN603 on 29/08/25.
//

import SwiftUI

struct card: View {
    let name: String
    let image: String
    let typemove: String
    @State var colortypemove: Color = .gray
    let type: String
    let duration: String
    var body: some View {
        VStack{
            ZStack {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(20)
                    .shadow(color: .black, radius: 10, x:0 , y:10)
                    .frame(width: 350, height:350)
                Button(action: {
                    //Action
                }) {
                    HStack {
                        Text(typemove)
                    }
                    .padding(.horizontal, 20.0)
                    .padding(.vertical, 5.0)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }.offset(y: 155).offset(x: 80)
            }.padding()
            
            HStack {
                Text(type)
                    .padding(5.0)
                    .foregroundStyle(.white)
                    .background(colortypemove)
                    .cornerRadius(5)
                Text(duration)
                Spacer()
            }.padding(.leading, 70.0)
            
            HStack {
                Text(name)
                    .multilineTextAlignment(.leading)
                    .font(.system(size: 32, weight: .bold))
                    .lineLimit(2)
                    .padding(.leading, 7.0)
                    .truncationMode(.middle)
                Spacer()
            }.padding(.leading, 60.0).padding(.bottom, 10.0)
            
            HStack {
                Text("Ver detalle").foregroundColor(.blue).font(.system(size: 16, weight: .bold)).underline()
                Image(systemName: "info.circle").foregroundStyle(.blue)
                Spacer()
            }.padding(.leading, 70.0)
            
        }.onAppear() {
            if type == "TBC"{
                colortypemove = .gray
            } else if type == "B" {
                colortypemove = .yellow
            } else if type == "A" {
                colortypemove = .green
            }
        }
    }
}

#Preview {
    card(name: "thunderbolts", image: "thunder", typemove: "Preventa",type: "TBC", duration: "155 min")
}
