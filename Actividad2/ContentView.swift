//
//  ContentView.swift
//  Actividad2
//
//  Created by WIN603 on 29/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false){
            HStack{
                card(name: "ThunderBolts", image: "thunder", typemove: "Preventa",type: "TBC", duration: "155 min")
                card(name: "4Fantasticos", image: "imax", typemove: "Preventa",type: "TBC", duration: "155 min")
                card(name: "Avengers Infinity War", image: "avvve", typemove: "Preventa",type: "TBC", duration: "155 min")
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
