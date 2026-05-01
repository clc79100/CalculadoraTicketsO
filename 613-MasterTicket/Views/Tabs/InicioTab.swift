//
//  InicioTab.swift
//  613-MasterTicket
//
//  Created by LIC-N2 on 23/04/26.
//

import SwiftUI

struct InicioTab: View {
    var body: some View {
        ZStack{
            LinearGradient(colors: [Color.yellow, Color.orange,Color.red], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            VStack(spacing: 20){
                Image("palaces")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 300)
                    .cornerRadius(15)
                    .shadow(radius: 10)
                    
                Text("Palaces")
                    .font(.largeTitle)
                    .bold()
            }
        }
    }
}

#Preview {
    InicioTab()
}
